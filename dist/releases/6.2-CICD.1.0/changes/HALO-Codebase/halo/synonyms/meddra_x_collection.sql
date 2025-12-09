-- liquibase formatted sql
-- changeset HALO:1764328987870 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_x_collection.sql:null:81d867bd0a699d8c1f8721036c28c99b099d93b0:create

create or replace editionable synonym halo.meddra_x_collection for halodb.vw_meddra_x_collection;

