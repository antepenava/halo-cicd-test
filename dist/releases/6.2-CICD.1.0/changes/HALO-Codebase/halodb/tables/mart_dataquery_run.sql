-- liquibase formatted sql
-- changeset HALODB:1764329687395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_dataquery_run.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_dataquery_run.sql:null:0afcaae861f62afc4c180b3913de845afbc47e65:create

create table halodb.mart_dataquery_run (
    run_master_id        number,
    run_revision         number,
    run_date             date,
    run_completed_time   timestamp(6),
    period               varchar2(100 char),
    source               varchar2(255 char),
    product_code         varchar2(20 char),
    product_name         varchar2(4000 byte),
    product_id           number,
    product_generic_name varchar2(4000 byte),
    atc_codes            varchar2(255 char),
    gmdn_codes           varchar2(255 char),
    active_ingredient    varchar2(4000 char),
    active_ingredient_id number,
    prr                  number,
    count_fatals         number,
    count_sadrs          number,
    count_adrs           number,
    count_phts           number,
    count_malfunctions   number,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    data_slice_seq_no    number,
    ror                  number,
    count_childcases     number,
    count_imes           number,
    count_alertterms     number,
    data_slice_start     date,
    data_slice_end       date
);

