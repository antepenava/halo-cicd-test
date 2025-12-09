-- liquibase formatted sql
-- changeset HALODB:1764329108082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_entity_id.sql:null:1a0459feef539b9d596e69436ca7c7ebe1eea428:create

create index halodb.idx_gom_agreement_x_org_entity_id on
    halodb.gom_agreement_x_org (
        entity_id
    );

