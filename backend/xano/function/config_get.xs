function "config_get" {
  description = "Read an app_config value with a fallback default."
  input {
    text key
    json fallback?
  }
  stack {
    db.get "app_config" {
      field_name = "key"
      field_value = $input.key
    } as $row
    var $val { value = $input.fallback }
    conditional {
      if ($row != null) {
        var.update $val { value = $row.value }
      }
    }
  }
  response = $val
  guid = "5nWzWa6q1LaS1yLkjNg50wbXgHY"
}
