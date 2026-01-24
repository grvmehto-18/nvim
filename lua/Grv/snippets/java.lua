-- ===============================
-- Java / Spring Boot Snippets
-- IntelliJ-like File Templates
-- ===============================

local ls = require("luasnip")
local s  = ls.snippet
local t  = ls.text_node
local i  = ls.insert_node
local f  = ls.function_node

-- Auto class name from file name
local function class_name()
  return vim.fn.expand("%:t:r")
end

return {

  -- ===============================
  -- Standard Java Class
  -- Trigger: cl
  -- ===============================
  s("cl", {
    t("public class "), f(class_name), t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Spring Boot Service
  -- Trigger: service
  -- ===============================
  s("service", {
    t({"@Service", "public class "}),
    f(class_name),
    t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Spring Boot Rest Controller
  -- Trigger: controller
  -- ===============================
  s("controller", {
    t({
      "@RestController",
      "@RequestMapping(\"/api\")",
      "public class "
    }),
    f(class_name),
    t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Spring Data Repository
  -- Trigger: repo
  -- ===============================
  s("repo", {
    t("public interface "),
    f(class_name),
    t(" extends JpaRepository<"),
    i(1, "Entity"),
    t(", "),
    i(2, "Long"),
    t({"> {", "}"})
  }),

  -- ===============================
  -- Java Interface
  -- Trigger: intf
  -- ===============================
  s("intf", {
    t("public interface "),
    f(class_name),
    t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Java Enum
  -- Trigger: enum
  -- ===============================
  s("enum", {
    t("public enum "),
    f(class_name),
    t({" {", "\t"}),
    i(1, "VALUE"),
    t({";", "}"})
  }),

  -- ===============================
  -- Java Record (Java 16+)
  -- Trigger: record
  -- ===============================
  s("record", {
    t("public record "),
    f(class_name),
    t("("),
    i(1, "String name"),
    t({") {", "}"})
  }),

  -- ===============================
  -- DTO (Lombok)
  -- Trigger: dto
  -- ===============================
  s("dto", {
    t({
      "@Data",
      "public class "
    }),
    f(class_name),
    t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Spring Configuration Class
  -- Trigger: config
  -- ===============================
  s("config", {
    t({
      "@Configuration",
      "public class "
    }),
    f(class_name),
    t({" {", "", "\t"}),
    i(0),
    t({"", "}"})
  }),

  -- ===============================
  -- Custom Runtime Exception
  -- Trigger: ex
  -- ===============================
  s("ex", {
    t("public class "),
    f(class_name),
    t(" extends RuntimeException {"),
    t({
      "",
      "\tpublic "
    }),
    f(class_name),
    t("(String message) {"),
    t({
      "",
      "\t\tsuper(message);",
      "\t}",
      "",
      "\tpublic "
    }),
    f(class_name),
    t("(String message, Throwable cause) {"),
    t({
      "",
      "\t\tsuper(message, cause);",
      "\t}",
      "}"
    })
  }),

  -- ===============================
  -- Spring Boot Main Application
  -- Trigger: main
  -- ===============================
  s("main", {
    t({
      "@SpringBootApplication",
      "public class "
    }),
    f(class_name),
    t({
      " {",
      "",
      "\tpublic static void main(String[] args) {",
      "\t\tSpringApplication.run("
    }),
    f(class_name),
    t({".class, args);", "\t}", "}"})
  }),

}
