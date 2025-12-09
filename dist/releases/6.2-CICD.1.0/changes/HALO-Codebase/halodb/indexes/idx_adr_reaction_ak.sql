-- liquibase formatted sql
-- changeset HALODB:1764329101672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_ak.sql:null:849404a44625a4216e9b15d25941ebf9779e620d:create

create index halodb.idx_adr_reaction_ak on
    halodb.gom_e2br3_e (
        master_id,
        revision
    );

