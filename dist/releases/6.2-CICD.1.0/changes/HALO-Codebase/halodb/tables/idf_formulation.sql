-- liquibase formatted sql
-- changeset HALODB:1764329683647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_formulation.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_formulation.sql:null:3b5fbf2fdecdddb3efa4377a14c4fc1f467aea38:create

create table halodb.idf_formulation (
    usage_classification number(1, 0) not null disable,
    dosage_form_kanji    varchar2(500 char) not null disable,
    dosage_form_en       varchar2(500 char),
    loaded_timestamp     timestamp(6),
    last_modified_date   timestamp(6) default current_timestamp not null disable,
    entity_id            number default 0 not null disable,
    dosage_form_code     varchar2(50 char),
    idf_formulation_id   number default ( halo.seq_idf_formulation_pk.nextval ) not null disable
)
no inmemory;

