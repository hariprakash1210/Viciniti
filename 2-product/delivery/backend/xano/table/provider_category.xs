table "provider_category" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text name filters=trim
    text name_hi? {
      description = "Hindi label (i18n-ready; more languages later via config or columns)"
    }
    text slug filters=trim|lower
    text icon?
    int sort?=100
    enum status?="active" {
      values = ["active", "hidden"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "slug"}]}
  ]
  guid = "kC1PCk5RAB7C9Q3nY8e9aF-BbUM"
}
