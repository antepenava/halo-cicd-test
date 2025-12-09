-- liquibase formatted sql
-- changeset HALODB:1764329647347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_data_load_templates.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_data_load_templates.sql:null:509188ebe13dd3c261f1dec32021a2e02ddf5786:create

create table halodb.gom_data_load_templates (
    gom_dl_map_name               varchar2(255 char),
    gom_dl_map_source_field       varchar2(255 char),
    gom_dl_map_target_item_name   varchar2(255 char),
    gom_dl_map_target_page        number,
    gom_dl_map_target_field_value varchar2(4000 char),
    gom_dl_col_name               varchar2(255 char),
    gom_data_load_templates_id    number default halo.seq_gom_data_load_templates_pk.nextval not null enable,
    last_modified_date            timestamp(6) default current_timestamp,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_dl_page_imp_id            number
)
    parallel;

alter table halodb.gom_data_load_templates
    add constraint cns_gom_data_load_templates_pk primary key ( gom_data_load_templates_id )
        using index enable;

alter table halodb.gom_data_load_templates
    add constraint gom_data_load_templates_id_nn check ( gom_data_load_templates_id is not null ) enable;

