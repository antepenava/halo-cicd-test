-- liquibase formatted sql
-- changeset HALO:1764329004584 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_ingredient_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_ingredient_cd.sql:null:bf3783b5692adf25352d204cf5da37fcf43fc5be:create

create or replace editionable synonym halo.whodd_c_ingredient_cd for halodb.vw_whodd_c_ingredient_cd;

