-- liquibase formatted sql
-- changeset HALO:1764329004081 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_version.sql:null:87e32098931180c8a6b98d6453df30f5edcc2517:create

create or replace editionable synonym halo.whodd_b_version for halodb.vw_whodd_b_version;

