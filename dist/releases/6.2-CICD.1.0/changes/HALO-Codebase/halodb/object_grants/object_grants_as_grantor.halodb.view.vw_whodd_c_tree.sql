-- liquibase formatted sql
-- changeset HALODB:1764246602907 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_tree.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_tree.sql:null:dbe40832313c802a9f76a67b3bdbd568a40e44f1:create

grant select on halodb.vw_whodd_c_tree to halo;

grant select on halodb.vw_whodd_c_tree to interface_datamart with grant option;

