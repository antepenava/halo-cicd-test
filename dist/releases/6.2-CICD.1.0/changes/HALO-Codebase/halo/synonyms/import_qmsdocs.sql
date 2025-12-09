-- liquibase formatted sql
-- changeset HALO:1764328982866 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\import_qmsdocs.sql
-- sqlcl_snapshot src/database/halo/synonyms/import_qmsdocs.sql:null:1e9e453296ab1353888f9559782d3e3cc5603bb8:create

create or replace editionable synonym halo.import_qmsdocs for halodb.vw_import_qmsdocs;

