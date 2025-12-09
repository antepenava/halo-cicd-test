-- liquibase formatted sql
-- changeset HALODB:1764329146216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_entity_id.sql:null:0e08add8524ee4addf627f2a854cbbb2ae438b3e:create

create index halodb.idx_gom_usergroups_entity_id on
    halodb.gom_usergroups (
        entity_id
    );

