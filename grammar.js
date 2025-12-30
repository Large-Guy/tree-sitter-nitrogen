module.exports = grammar({
  name: "nitrogen",

  extras: ($) => [/\s/, $.comment],

  rules: {
    source_file: ($) => repeat($._statement),

    _statement: ($) =>
      choice(
        $.function_definition,
        $.variable_definition,
        $.return_statement,
        $.block,
      ),

    function_definition: ($) =>
      seq($.typed_identifier, "(", optional($.parameter_list), ")", $.block),

    parameter_list: ($) =>
      seq($.typed_identifier, repeat(seq(",", $.typed_identifier))),

    variable_definition: ($) =>
      seq($.typed_identifier, optional(seq("=", $.expression)), ";"),

    return_statement: ($) => seq("return", optional($.expression), ";"),

    block: ($) => seq("{", repeat($._statement), "}"),

    typed_identifier: ($) => seq($.type, $.identifier),

    expression: ($) =>
      choice($.binary_expression, $.identifier, $.number, $.string),

    binary_expression: ($) =>
      prec.left(seq($.expression, choice("+", "-", "*", "/"), $.expression)),

    type: (_) => /[a-zA-Z_][a-zA-Z0-9_]*/,

    identifier: (_) => /[a-zA-Z_][a-zA-Z0-9_]*/,

    number: (_) => /\d+/,

    string: (_) => /"([^"\\]|\\.)*"/,

    comment: (_) => token(seq("//", /.*/)),
  },
});
