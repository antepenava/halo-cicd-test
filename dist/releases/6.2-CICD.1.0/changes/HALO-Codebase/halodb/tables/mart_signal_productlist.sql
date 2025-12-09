-- liquibase formatted sql
-- changeset HALODB:1764329687775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_signal_productlist.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_signal_productlist.sql:null:8232958bf705fc4d06667fee2063b337a7c7b1b2:create

create table halodb.mart_signal_productlist (
    product_code                  number,
    product_name                  varchar2(255 char),
    prr_high_p0                   number,
    "PRR_HIGH_P-1"                number,
    "PRR_HIGH_P-2"                number,
    "PRR_HIGH_P-3"                number,
    adrs_p0                       number,
    "ADRS_P-1"                    number,
    "ADRS_P-2"                    number,
    "ADRS_P-3"                    number,
    product_generic_name          varchar2(255 char),
    sdr_3                         date,
    sdr_5                         date,
    adrs_total                    number,
    sdrs_total                    number,
    primary_signal_detection      number,
    last_signal_detection_run     date,
    atc_code                      varchar2(50 char),
    active_ingredient             varchar2(255 char),
    active_ingredient_id          number,
    product_id                    number,
    product_additional_monitoring number,
    source                        varchar2(255 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

