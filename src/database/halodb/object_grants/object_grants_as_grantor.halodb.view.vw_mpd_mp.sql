grant delete on halodb.vw_mpd_mp to halo;

grant insert on halodb.vw_mpd_mp to halo;

grant select on halodb.vw_mpd_mp to halo with grant option;

grant select on halodb.vw_mpd_mp to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_mp to utplsql3;

grant update on halodb.vw_mpd_mp to halo;


-- sqlcl_snapshot {"hash":"7144abba48f4ba98cbe90210ce030bc16bc7ed03","type":"OBJECT_GRANT","name":"object_grants_as_grantor.HALODB.VIEW.VW_MPD_MP","schemaName":"HALODB","sxml":""}