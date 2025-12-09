-- liquibase formatted sql
-- changeset HALODB:1764329630465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_device.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_device.sql:null:1d6c8768cc12b9785c1b558aceab8111d55cf422:create

alter table halodb.mpd_pi
    add constraint fk_mpd_device
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;

