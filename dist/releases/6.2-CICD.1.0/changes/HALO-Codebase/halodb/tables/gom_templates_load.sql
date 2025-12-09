-- liquibase formatted sql
-- changeset HALODB:1764329673108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_templates_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_templates_load.sql:null:2baf7f0e63ad399515bb8aaace721980ec07cf8f:create

create table halodb.gom_templates_load (
    id                 number,
    filename           varchar2(1020 char) not null enable,
    process_id         number,
    workflow_id        number,
    template_name      varchar2(255 char),
    modified           timestamp(6),
    modified_by        varchar2(255 char),
    template           blob,
    type_id            number,
    last_modified_date timestamp(6),
    entity_id          number not null enable,
    nullified_date     timestamp(6)
);

