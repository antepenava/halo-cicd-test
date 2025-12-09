create index halodb.unq_mpd_mp_package on
    halodb.mpd_mp_package (
        package_description
    );


-- sqlcl_snapshot {"hash":"c5a2e3231cc87adafd379e8868743d147424b32f","type":"INDEX","name":"UNQ_MPD_MP_PACKAGE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>UNQ_MPD_MP_PACKAGE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PACKAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_DESCRIPTION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}