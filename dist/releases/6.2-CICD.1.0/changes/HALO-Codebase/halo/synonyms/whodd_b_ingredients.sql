-- liquibase formatted sql
-- changeset HALO:1764329003334 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_ingredients.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_ingredients.sql:null:dab5831e844eb6ae24c25c3aeac46255988dd6bf:create

create or replace editionable synonym halo.whodd_b_ingredients for halodb.vw_whodd_b_ingredients;

