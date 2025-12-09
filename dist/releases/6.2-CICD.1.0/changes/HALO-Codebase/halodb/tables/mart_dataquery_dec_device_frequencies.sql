-- liquibase formatted sql
-- changeset HALODB:1764329686565 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_dataquery_dec_device_frequencies.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_dataquery_dec_device_frequencies.sql:null:e34e9aa287c117632956cff7cbcfe8fe57fb977e:create

create table halodb.mart_dataquery_dec_device_frequencies (
    product_id                    number,
    product_code                  number,
    product_name                  varchar2(255 char),
    product_additional_monitoring number,
    prr                           number,
    eb05                          number,
    problem_code                  varchar2(255 char),
    source                        varchar2(255 char),
    run_master_id                 number,
    run_revision                  number,
    alert_id                      number,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    data_slice_seq_no             number
);

