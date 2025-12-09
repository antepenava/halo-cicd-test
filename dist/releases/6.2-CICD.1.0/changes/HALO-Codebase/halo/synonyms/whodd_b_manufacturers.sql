-- liquibase formatted sql
-- changeset HALO:1764329003807 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_manufacturers.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_manufacturers.sql:null:fefaf1451d52dd8c25cfd32d0a1b31b385b220da:create

create or replace editionable synonym halo.whodd_b_manufacturers for halodb.vw_whodd_b_manufacturers;

