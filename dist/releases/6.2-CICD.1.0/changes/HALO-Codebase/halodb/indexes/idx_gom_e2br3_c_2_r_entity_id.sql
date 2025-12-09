-- liquibase formatted sql
-- changeset HALODB:1764329117622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_entity_id.sql:null:1e6bd887073e8a97c0b318f88e520e5cdeeddbea:create

create index halodb.idx_gom_e2br3_c_2_r_entity_id on
    halodb.gom_e2br3_c_2_r (
        entity_id
    );

