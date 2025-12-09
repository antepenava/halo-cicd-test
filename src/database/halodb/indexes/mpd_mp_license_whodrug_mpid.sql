create index halodb.mpd_mp_license_whodrug_mpid on
    halodb.mpd_mp_license (
        whodrug_mpid
    );


-- sqlcl_snapshot {"hash":"d43ac568089e4cca68951824e2b890181e225856","type":"INDEX","name":"MPD_MP_LICENSE_WHODRUG_MPID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_MP_LICENSE_WHODRUG_MPID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_LICENSE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODRUG_MPID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}