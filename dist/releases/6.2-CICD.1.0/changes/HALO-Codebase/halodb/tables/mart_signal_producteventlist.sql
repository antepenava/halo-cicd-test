-- liquibase formatted sql
-- changeset HALODB:1764329687690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_signal_producteventlist.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_signal_producteventlist.sql:null:6a91cecbf4957af4b4d26910a5982a32a9b35108:create

create table halodb.mart_signal_producteventlist (
    product_code              number,
    product_name              varchar2(255 char),
    event_llt                 number,
    prr_p0                    number,
    "PRR_P-1"                 number,
    "PRR_P-2"                 number,
    "PRR_P-3"                 number,
    adrs_p0                   number,
    "ADRS_P-1"                number,
    "ADRS_P-2"                number,
    "ADRS_P-3"                number,
    product_generic_name      varchar2(255 char),
    sdr_3                     date,
    sdr_5                     date,
    adrs_total                number,
    sdrs_total                number,
    primary_signal_detection  number,
    last_signal_detection_run date,
    atc_code                  varchar2(50 char),
    active_ingredient         varchar2(255 char),
    active_ingredient_id      number,
    product_id                number,
    event_soc                 number,
    source                    varchar2(255 char),
    sadrs_p0                  number,
    "SADRS_P-1"               number,
    "SADRS_P-2"               number,
    "SADRS_P-3"               number,
    p0_definition             varchar2(100 char),
    "P-1_DEFINITION"          varchar2(100 char),
    "P-2_DEFINITION"          varchar2(100 char),
    "P-3_DEFINITION"          varchar2(100 char),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

