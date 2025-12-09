-- liquibase formatted sql
-- changeset HALO:1764328961492 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_x_collection.sql:null:0079a05f5e3c7fb8496eb209c20340eda3ba600d:create

create or replace editionable synonym halo.gmdn_x_collection for halodb.vw_gmdn_x_collection;

