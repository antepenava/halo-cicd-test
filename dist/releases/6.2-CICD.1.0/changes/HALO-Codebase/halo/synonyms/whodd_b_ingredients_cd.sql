-- liquibase formatted sql
-- changeset HALO:1764329003405 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_ingredients_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_ingredients_cd.sql:null:346bd490e31381d62275a78d02460974befeb64b:create

create or replace editionable synonym halo.whodd_b_ingredients_cd for halodb.vw_whodd_b_ingredients_cd;

