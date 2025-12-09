-- liquibase formatted sql
-- changeset HALODB:1764329672774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_template_parameters_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_template_parameters_load.sql:null:460162dc5fbcedf474fad079e9df3c4522dbd806:create

create table halodb.gom_template_parameters_load (
    id                          number,
    template_id                 number,
    template_placeholder        varchar2(255 char),
    placeholder_type            number,
    placeholder_data            varchar2(4000 char),
    placeholder_ir_region_id    varchar2(500 char),
    placeholder_ir_page_id      number,
    placeholder_ir_saved_report varchar2(500 char),
    placeholder_ir_parameters   clob,
    last_modified_date          timestamp(6),
    entity_id                   number not null enable,
    placeholder_level           number(2, 0),
    placeholder_requirements    varchar2(4000 byte)
);

