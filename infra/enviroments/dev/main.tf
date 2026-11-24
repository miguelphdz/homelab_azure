locals {
    workload = "portafolio"
    env = "dev"
    region = "mexicocentral"
    instance = "002"

    #common suffix for most resources
    suffix = "${local.workload}-{local.env}-${local.region}-${local.instance}"

    #specific names with restrictions
    rg_name = "rg-${local.suffix}"
    kv_name = "kv-${local.workload}-${local.env}-${local.instance}"
    app_name = "app-${local.suffix}"
    sql_name = "sql-${local.suffix}"
    asp_name = "asp-${local.suffix}"

    #storage: only lowecase/numbers <=24
    st_name = "st${local.workload}${local.env}${local.instance}" #stportafoliodev001
}