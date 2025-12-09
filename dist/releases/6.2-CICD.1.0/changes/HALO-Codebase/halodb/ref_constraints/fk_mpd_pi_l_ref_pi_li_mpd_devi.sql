-- liquibase formatted sql
-- changeset HALODB:1764329630520 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_pi_l_ref_pi_li_mpd_devi.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_pi_l_ref_pi_li_mpd_devi.sql:null:542015cf27f42a36c6a3db117bbb36236e7d5c49:create

alter table halodb.mpd_pi_link_device
    add constraint fk_mpd_pi_l_ref_pi_li_mpd_devi
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;

