grant delete on halodb.vw_mpd_pi to halo;

grant insert on halodb.vw_mpd_pi to halo;

grant select on halodb.vw_mpd_pi to halo with grant option;

grant select on halodb.vw_mpd_pi to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_pi to utplsql3;

grant update on halodb.vw_mpd_pi to halo;


-- sqlcl_snapshot {"hash":"74665ec5265d4400b0c55971304535571e8fd3c4","type":"OBJECT_GRANT","name":"object_grants_as_grantor.HALODB.VIEW.VW_MPD_PI","schemaName":"HALODB","sxml":""}