-- liquibase formatted sql
-- changeset HALO:1764329004967 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_med_prod.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_med_prod.sql:null:8785b88e2a4c345fcaa961aad5b8bcec274d09a7:create

create or replace editionable synonym halo.whodd_c_med_prod for halodb.vw_whodd_c_med_prod;

