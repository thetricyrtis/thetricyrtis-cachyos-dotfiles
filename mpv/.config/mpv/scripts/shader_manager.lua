local utils = require "mp.utils"

local shader_path = os.getenv("HOME") .. "/.config/mpv/shaders/"

local active_shaders = {}


local function get_shaders()

    local result = {}

    local files = utils.readdir(shader_path, "files")

    if not files then
        return result
    end

    for _, file in ipairs(files) do
        if file:match("%.glsl$") then
            table.insert(result, file)
        end
    end

    table.sort(result)

    return result
end



local function find_shader(file)

    for i, shader in ipairs(active_shaders) do
        if shader == file then
            return i
        end
    end

    return nil
end



local function apply_shaders()

    mp.commandv(
        "change-list",
        "glsl-shaders",
        "clr"
    )


    for _, file in ipairs(active_shaders) do

        mp.commandv(
            "change-list",
            "glsl-shaders",
            "append",
            "~~/shaders/" .. file
        )

    end


    if #active_shaders > 0 then

        mp.osd_message(
            "Shaders: " ..
            table.concat(active_shaders, ", ")
        )

    else

        mp.osd_message(
            "Shaders OFF"
        )

    end

end



local function toggle_shader(file)

    local index = find_shader(file)


    if index then

        table.remove(
            active_shaders,
            index
        )

    else

        table.insert(
            active_shaders,
            file
        )

    end


    apply_shaders()

end



local function clear_shader()

    active_shaders = {}

    mp.commandv(
        "change-list",
        "glsl-shaders",
        "clr"
    )

    mp.osd_message(
        "Shaders OFF"
    )

end



local function open_shader_menu()

    local items = {

        {
            title = "OFF",
            icon = "close",
            value = "clear"
        }

    }


    for _, shader in ipairs(get_shaders()) do

        local active = ""

        if find_shader(shader) then
            active = "✓ "
        end


        table.insert(
            items,
            {
                title = active .. shader,
                value = shader
            }
        )

    end



    local menu = {

        type = "shader_manager",

        title = "Shaders",

        search_style = "palette",

        items = items,

        callback = {
            "shader_manager",
            "menu_event"
        }

    }



    mp.commandv(
        "script-message-to",
        "uosc",
        "open-menu",
        utils.format_json(menu)
    )

end




mp.register_script_message(
    "menu_event",

    function(json)

        local event =
            utils.parse_json(json)


        if not event or event.type ~= "activate" then
            return
        end


        if event.value == "clear" then

            clear_shader()

        else

            toggle_shader(
                event.value
            )

        end

    end
)



mp.add_key_binding(
    "u",
    "shader_manager",
    open_shader_menu
)
