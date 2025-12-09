-- liquibase formatted sql
-- changeset HALO:1764329003194 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_dsource.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_dsource.sql:null:875333d6acf40eac390dce296a87f575afef4c36:create

create or replace editionable synonym halo.whodd_b_dsource for halodb.vw_whodd_b_dsource;

