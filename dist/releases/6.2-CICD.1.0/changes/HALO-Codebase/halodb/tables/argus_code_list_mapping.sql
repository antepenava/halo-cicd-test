-- liquibase formatted sql
-- changeset HALODB:1764329639330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\argus_code_list_mapping.sql
-- sqlcl_snapshot src/database/halodb/tables/argus_code_list_mapping.sql:null:eda5ff04de9547f55bd5eada6a26598b2012260e:create

create table halodb.argus_code_list_mapping (
    argus_code_list_id   varchar2(200 char),
    argus_decode_context varchar2(50 char),
    argus_code           varchar2(50 char),
    argus_display_value  varchar2(500 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

