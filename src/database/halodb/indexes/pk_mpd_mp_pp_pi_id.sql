create index halodb.pk_mpd_mp_pp_pi_id on
    halodb.mpd_mp_pp (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"15f6bf67682364e7905b6be45069baf5f8c32dd6","type":"INDEX","name":"PK_MPD_MP_PP_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_MP_PP_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}