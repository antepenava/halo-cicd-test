-- liquibase formatted sql
-- changeset HALODB:1764329683822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_formulation_load.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_formulation_load.sql:null:209370b0686fc0bd0eeb1f961a4a067dda1f4766:create

create table halodb.idf_formulation_load (
    usage_classification number(1, 0) not null disable,
    dosage_form_code     number not null disable,
    dosage_form_kanji    varchar2(2000 char) not null disable,
    dosage_form_en       varchar2(2000 char),
    loaded_timestamp     timestamp(6),
    last_modified_date   timestamp(6) default current_timestamp not null disable,
    entity_id            number default 0 not null disable
)
no inmemory;

