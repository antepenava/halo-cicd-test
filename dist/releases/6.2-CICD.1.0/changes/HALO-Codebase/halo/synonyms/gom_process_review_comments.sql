-- liquibase formatted sql
-- changeset HALO:1764328975554 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_review_comments.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_review_comments.sql:null:28eff1891af34c5f393d04b5239c705702cedf1e:create

create or replace editionable synonym halo.gom_process_review_comments for halodb.vw_gom_process_review_comments;

