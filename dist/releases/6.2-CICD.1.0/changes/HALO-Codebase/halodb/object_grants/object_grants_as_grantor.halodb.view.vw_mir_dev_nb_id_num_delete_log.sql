-- liquibase formatted sql
-- changeset HALODB:1764246593370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_nb_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_nb_id_num_delete_log.sql:null:027cb33d0630ff3d00cc81b6dca60599809fa95e:create

grant delete on halodb.vw_mir_dev_nb_id_num_delete_log to halo;

grant insert on halodb.vw_mir_dev_nb_id_num_delete_log to halo;

grant select on halodb.vw_mir_dev_nb_id_num_delete_log to halo with grant option;

grant select on halodb.vw_mir_dev_nb_id_num_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_nb_id_num_delete_log to halo;

