-- liquibase formatted sql
-- changeset HALO:1764329004514 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_ingredient.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_ingredient.sql:null:d49ec911cde75d81877f00b8e9bc5ccf014b8fb5:create

create or replace editionable synonym halo.whodd_c_ingredient for halodb.vw_whodd_c_ingredient;

