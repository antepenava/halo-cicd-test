-- liquibase formatted sql
-- changeset HALODB:1764329098765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_template_parameters_unique.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_template_parameters_unique.sql:null:b8e3e53d6bcc4b802dcc270985dff4b033d5e94a:create

create unique index halodb.gom_template_parameters_unique on
    halodb.gom_template_parameters (
        template_id,
        template_placeholder,
        entity_id
    );

