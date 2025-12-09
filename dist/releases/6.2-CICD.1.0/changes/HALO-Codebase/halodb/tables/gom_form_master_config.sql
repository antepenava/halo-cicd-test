-- liquibase formatted sql
-- changeset HALODB:1764329661487 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_form_master_config.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_form_master_config.sql:null:60368ca6513585be3bcd0b73e68f0c7da3f8b8b8:create

create table halodb.gom_form_master_config (
    gom_form_master_config_id number default ( halo.form_master_seq.nextval ) not null enable,
    form_name                 varchar2(100 byte) not null enable,
    form_classification_keys  varchar2(500 byte),
    form_description          varchar2(500 byte),
    parent_form_id            number,
    language_code             varchar2(3 byte),
    form_deactivated          number default 0 not null enable,
    created_by                varchar2(255 byte) not null enable,
    created_date              timestamp(6),
    last_modified_date        timestamp(6) default current_timestamp not null enable,
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.gom_form_master_config add primary key ( gom_form_master_config_id )
    using index enable;

