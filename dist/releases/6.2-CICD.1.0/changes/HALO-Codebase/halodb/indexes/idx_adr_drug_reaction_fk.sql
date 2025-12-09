-- liquibase formatted sql
-- changeset HALODB:1764329100809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_reaction_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_reaction_fk.sql:null:b9d3c7b26636916cba4c104643e8a033a8d412f7:create

create index halodb.idx_adr_drug_reaction_fk on
    halodb.gom_e2br3_g_k_9_i (
        product_id
    );

