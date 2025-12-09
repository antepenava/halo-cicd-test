-- liquibase formatted sql
-- changeset HALO:1764328999620 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\openfda_json.sql
-- sqlcl_snapshot src/database/halo/synonyms/openfda_json.sql:null:6a86a7d52d6aeaf60149079e9558f5c7debcc478:create

create or replace editionable synonym halo.openfda_json for halodb.vw_openfda_json;

