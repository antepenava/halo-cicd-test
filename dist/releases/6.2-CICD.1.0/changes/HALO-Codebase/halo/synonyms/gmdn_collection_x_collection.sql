-- liquibase formatted sql
-- changeset HALO:1764328960494 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_collection_x_collection.sql:null:5ced5d60be056b3d3c4b2006035dca263c4936e0:create

create or replace editionable synonym halo.gmdn_collection_x_collection for halodb.vw_gmdn_collection_x_collection;

