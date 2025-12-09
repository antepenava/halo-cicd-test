-- liquibase formatted sql
-- changeset HALODB:1764329672499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_template_parameters.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_template_parameters.sql:null:8b22d04084f10f488b0933d6b86f472094b54095:create

create table halodb.gom_template_parameters (
    id                          number default halo.gom_template_parameters_seq.nextval,
    template_id                 number,
    template_placeholder        varchar2(255 char),
    placeholder_type            number,
    placeholder_data            varchar2(4000 char),
    placeholder_ir_region_id    varchar2(500 char),
    placeholder_ir_page_id      number,
    placeholder_ir_saved_report varchar2(500 char),
    placeholder_ir_parameters   clob,
    last_modified_date          timestamp(6) default current_timestamp,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    placeholder_level           number(2, 0),
    placeholder_requirements    varchar2(4000 byte)
)
    parallel;

create unique index halodb.gom_template_parameters_pk on
    halodb.gom_template_parameters (
        id
    );

alter table halodb.gom_template_parameters
    add constraint gom_template_parameters_id_nn check ( id is not null ) enable;

alter table halodb.gom_template_parameters
    add constraint gom_template_parameters_pk
        primary key ( id )
            using index halodb.gom_template_parameters_pk enable;

