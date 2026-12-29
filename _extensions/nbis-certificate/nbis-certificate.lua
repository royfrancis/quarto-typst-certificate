-- prepares metadata for the typst template

-- fonts that are used when none of the requested fonts are found, in order of preference
local fallback_fonts = {
  "Lato", "Carlito", "Helvetica Neue", "Arial", "Liberation Sans", "DejaVu Sans", "Noto Sans"
}

-- settings that are printed as text
local text_keys = {
  "title", "intro", "participant", "statement", "workshop", "date-range", "dates", "location",
  "length", "footnotes", "version", "date", "footer-text"
}

local image_keys = { "bg-image", "logo-image" }
local footer_keys = { "footnotes", "version", "date", "footer-text" }
local color_keys = { "text-color", "accent-color" }
local signer_keys = { "name", "text", "image" }

local size_keys = { "font-size", "fontsize", "logo-height", "sign-height", "gap" }
local size_units = { "mm", "cm", "in", "pt", "em" }

local setting_keys = {
  "title", "intro", "participant", "statement", "workshop", "date-range", "dates", "location",
  "length", "topics", "signers", "footnotes", "version", "date", "date-format", "footer-text",
  "lang", "bg-image", "logo-image", "logo-height", "sign-height", "papersize", "font",
  "font-size", "fontsize", "gap", "text-color", "accent-color"
}

local ignored_keys = {
  ["margin"] = "The margins of the certificate are fixed.",
  ["mainfont"] = "Use 'font' to set the font."
}

local function warn(message)
  quarto.log.warning("nbis-certificate: " .. message)
end

local function is_map(value)
  return pandoc.utils.type(value) == "table"
end

local function typst_string(text)
  return '"' .. text:gsub('[\\"]', "\\%0") .. '"'
end

-- typst code that is not escaped by pandoc
local function typst(code)
  return pandoc.Inlines({ pandoc.RawInline("typst", code) })
end

-- items of a list, or a single value as a list
local function as_list(value)
  if value == nil then return {} end
  return pandoc.utils.type(value) == "List" and value or { value }
end

-- text as written in the yaml, before it was parsed as markdown
local function source_text(value)
  local kind = pandoc.utils.type(value)
  if kind ~= "Inlines" and kind ~= "Blocks" then
    return pandoc.utils.stringify(value)
  end
  local blocks = kind == "Blocks" and value or { pandoc.Plain(value) }
  local text = pandoc.write(pandoc.Pandoc(blocks), "markdown", { wrap_text = "none" })
  return (text:gsub("%s+$", ""):gsub("\\(%W)", "%1"))
end

-- citations in the metadata are printed as written, unless there is a bibliography
local function plain_citations(meta)
  if meta.bibliography ~= nil then return meta end
  return pandoc.Pandoc({}, meta):walk({
    Cite = function(el) return el.content end
  }).meta
end

-- output of the typst command in quarto, or nothing if it cannot be run
local function run_typst(args)
  if quarto.paths ~= nil and quarto.paths.typst ~= nil then
    local ran, output = pcall(pandoc.pipe, quarto.paths.typst(), args, "")
    return ran and output or nil
  end
  -- older versions of quarto do not have the path, so it is found from the path of quarto
  local folder = pandoc.path.directory(quarto.config.cli_path() or "")
  for _, name in ipairs({ "aarch64", "x86_64" }) do
    local command = pandoc.path.join({ folder, "tools", name, "typst" })
    local ran, output = pcall(pandoc.pipe, command, args, "")
    if ran then return output end
  end
end

-- lowercase names of the fonts that typst finds, or nothing if they cannot be listed
local function available_fonts(font_paths)
  local args = { "fonts" }
  for _, path in ipairs(as_list(font_paths)) do
    table.insert(args, "--font-path")
    table.insert(args, pandoc.utils.stringify(path))
  end
  local output = run_typst(args)
  if output == nil then return nil end
  local fonts = {}
  for name in output:gmatch("[^\r\n]+") do fonts[name:lower()] = true end
  return fonts
end

-- requested fonts that are available, or a fallback font if there are none
local function font_value(value, font_paths)
  local families = pandoc.List({})
  for _, item in ipairs(as_list(value)) do
    local family = pandoc.utils.stringify(item)
    if family ~= "" then families:insert(family) end
  end
  if #families == 0 then families:insert("Lato") end

  local available = available_fonts(font_paths)
  if available ~= nil then
    local found = families:filter(function(family) return available[family:lower()] end)
    local missing = families:filter(function(family) return not available[family:lower()] end)
    if #found == 0 then
      for _, family in ipairs(fallback_fonts) do
        if available[family:lower()] then
          found:insert(family)
          break
        end
      end
    end
    if #found > 0 then
      if #missing > 0 then
        warn("font not found: " .. table.concat(missing, ", ") .. ". Using " .. table.concat(found, ", ") .. ".")
      end
      families = found
    end
  else
    families = families .. fallback_fonts
  end
  -- the last comma makes an array of a single font
  local code = "(" .. table.concat(families:map(typst_string), ", ") .. ",)"
  return typst(code)
end

-- text that starts like a list or a heading in typst is printed as written
local function plain_start(value)
  if pandoc.utils.type(value) == "Inlines" and #value > 0 then
    value:insert(1, pandoc.RawInline("typst", "#[];"))
  end
  return value
end

-- sizes that are not valid are passed as text, so that the template stops with a message
local function size_value(value)
  local text = pandoc.utils.stringify(value)
  if text == "" then return nil end
  local number, unit = text:match("^([+-]?%d*%.?%d+)%s*(%a+)$")
  if number ~= nil and pandoc.List.includes(size_units, unit:lower()) then
    return typst(number:gsub("^([+-]?)%.", "%10.") .. unit:lower())
  end
  -- calculations such as 1em + 2mm
  if text:match("^[%w%s%.+*/()-]+$") and text:match("%d%a+%s*[+*/-]") then
    return typst(text)
  end
  return typst(typst_string(text))
end

-- image with alternative text, or nothing if there is no path. false or none removes an image
local function image_value(value, name)
  if value == false or source_text(value) == "none" then return nil end
  local path, alt = value, nil
  if is_map(value) then path, alt = value.path, value.alt end
  if path == nil or pandoc.utils.stringify(path) == "" then
    if is_map(value) then warn(name .. " has no 'path' and is ignored.") end
    return nil
  end
  local alt_code = alt ~= nil and typst_string(pandoc.utils.stringify(alt)) or "none"
  return typst("(path: " .. typst_string(source_text(path)) .. ", alt: " .. alt_code .. ")")
end

local function lang_value(value)
  local text = source_text(value):gsub("_", "-")
  if text:match("^%a%a%a?$") or text:match("^%a%a%a?%-[%w-]+$") then
    return pandoc.Inlines({ pandoc.Str(text) })
  end
  if text ~= "" then
    warn("'lang' must be a language code, for example sv or en-GB, and is ignored.")
  end
  return nil
end

-- the title of the pdf document and the footer cannot have footnotes
local function without_notes(value)
  local kind = pandoc.utils.type(value)
  if kind ~= "Inlines" and kind ~= "Blocks" then return value end
  return value:walk({ Note = function() return {} end })
end

-- number of edits between two strings
local function edit_distance(a, b)
  local previous = {}
  for j = 0, #b do previous[j] = j end
  for i = 1, #a do
    local current = { [0] = i }
    for j = 1, #b do
      local cost = a:sub(i, i) == b:sub(j, j) and 0 or 1
      current[j] = math.min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + cost)
    end
    previous = current
  end
  return previous[#b]
end

local function check_settings(meta)
  for key, advice in pairs(ignored_keys) do
    if meta[key] ~= nil then warn("'" .. key .. "' is ignored. " .. advice) end
  end
  for key, _ in pairs(meta) do
    if not pandoc.List.includes(setting_keys, key) and ignored_keys[key] == nil then
      for _, setting in ipairs(setting_keys) do
        -- options of quarto such as fig-height can be similar, but start with another letter
        local same_start = key:sub(1, 1):lower() == setting:sub(1, 1)
        if same_start and edit_distance(key:lower(), setting) <= math.min(2, #setting // 4) then
          warn("unknown setting '" .. key .. "' is ignored. Did you mean '" .. setting .. "'?")
          break
        end
      end
    end
  end
end

-- typst does not print the text of footnotes that are in the footer
local function footer_value(value, key)
  local kind = pandoc.utils.type(value)
  if kind ~= "Inlines" and kind ~= "Blocks" then return value end
  local has_note = false
  value:walk({ Note = function() has_note = true end })
  if has_note then
    warn("the footnote in '" .. key .. "' is ignored. Write it as normal text.")
  end
  return without_notes(value)
end

local function color_value(value, key)
  if pandoc.utils.stringify(value) == "" and value ~= false then
    warn("'" .. key .. "' is empty, using the default. Hex colors must be quoted, for example \"#444444\".")
    return nil
  end
  return typst(typst_string(source_text(value)))
end

-- setting that is written without a value
local function is_unset(value)
  local kind = pandoc.utils.type(value)
  return value == nil or (kind ~= "List" and kind ~= "table" and pandoc.utils.stringify(value) == "")
end

-- a list of texts is printed with one text on each line
local function join_lines(value)
  if pandoc.utils.type(value) ~= "List" then return value end
  local lines = pandoc.Inlines({})
  for i, item in ipairs(value) do
    if i > 1 then lines:insert(pandoc.LineBreak()) end
    local kind = pandoc.utils.type(item)
    if kind == "Blocks" then item = pandoc.utils.blocks_to_inlines(item) end
    if kind ~= "Blocks" and kind ~= "Inlines" then
      item = pandoc.Inlines({ pandoc.Str(pandoc.utils.stringify(item)) })
    end
    lines:extend(item)
  end
  return lines
end

local function prepare_signers(value)
  if is_unset(value) then return nil end
  local signers = pandoc.List({})
  for i, signer in ipairs(as_list(value)) do
    if is_map(signer) then
      for key, _ in pairs(signer) do
        if not pandoc.List.includes(signer_keys, key) then
          warn("unknown key '" .. key .. "' in signer " .. i .. " is ignored.")
        end
      end
      if signer.image ~= nil then
        signer.image = image_value(signer.image, "'image' in signer " .. i)
      end
      if signer.name ~= nil then signer.name = plain_start(signer.name) end
      if signer.text ~= nil then signer.text = plain_start(join_lines(signer.text)) end
      signers:insert(signer)
    else
      warn("signer " .. i .. " is ignored, it must have keys such as 'name'.")
    end
  end
  return #signers > 0 and signers or nil
end

function Meta(meta)
  meta = plain_citations(meta)
  check_settings(meta)
  if meta.title ~= nil then meta["document-title"] = plain_start(without_notes(meta.title)) end
  for _, key in ipairs(footer_keys) do
    if meta[key] ~= nil then meta[key] = footer_value(meta[key], key) end
  end
  for _, key in ipairs(text_keys) do
    if meta[key] ~= nil then meta[key] = plain_start(meta[key]) end
  end
  for _, topic in ipairs(as_list(meta.topics)) do plain_start(topic) end
  meta.signers = prepare_signers(meta.signers)
  if meta.lang ~= nil then meta.lang = lang_value(meta.lang) end
  for _, key in ipairs(image_keys) do
    if meta[key] ~= nil then meta[key] = image_value(meta[key], "'" .. key .. "'") end
  end
  for _, key in ipairs(color_keys) do
    if meta[key] ~= nil then meta[key] = color_value(meta[key], key) end
  end
  for _, key in ipairs(size_keys) do
    if meta[key] ~= nil then meta[key] = size_value(meta[key]) end
  end
  meta.font = font_value(meta.font, meta["font-paths"])
  return meta
end
