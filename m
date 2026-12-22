Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C0606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 18:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PHib5ZNm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd9v01Z4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0MDmWKisUg7n5f1h05WUOBmU+XtU3Czcm/v0hGcJXBk=; b=PHib5ZNmqDlMFFwC2C+fEKUMNt
	7nsitNxGXQYMtPmFTjQteJHD3kJM90sYI3J+PNw2xRCQUYFFhKcPdqadoQAyJDvUsU2mbf4HD9o1r
	DYC0sS5/Pr8tyCtT0EX2LgsqBU4o/rI8zlHFzYNgvZOOyRmLLsUK73TgUNySyiGVj9ds0rdrrTSxh
	E+j1/DpA/OjDA4gWpiz0zic7YxVA1788qxsSsazjIeQ65Cw2uI8MIR5bgpETCkPtA6I8T/UIJnFF5
	xveWds/8vpF6X0FnPjkeS9rhdT0bIw/aufGnn/NuwLCqQkYOo5jnb5PuNLakR0xquJfXFfl7jb2n/
	zEdJlUVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg54Y-0000000BKGZ-1zgJ;
	Tue, 22 Dec 2026 18:58:54 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg54V-0000000BKG9-1Nta
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 18:58:52 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5f9938cso645351c88.1
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965930; x=1798570730; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=qd9v01Z4MeaIiYF6zJzjZbzXbCh+OdP+AMCQxXYtQ5t0nsLTWOTY9FWKfZoc5puBI9
         T0833sPDud2tr7s3NjhwJGUzR5f4fO5+9+uLxZeQnBEbdPtzImKJgUAfYlYoowHpXEEr
         6YK2VvXDhYKt09XcuwfFlybumdYZ23AmP4nphyVeujLDL+4fou6ENKj0TGjsdhoZ5Zpc
         P/TsXxQwNOtDKSQQXdlS1Iv6F5DG+jDCux75Ec9aA94p2s23el63tPyZN+Be3GZ+rc6i
         OQowH7PnxcbQIsxuH0BiL8kSdkJxXtVCdHPH2rryQJMUVqsauMhK2mmbZafuv4dRz/I3
         4Cyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965930; x=1798570730;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=jltjPNVIZksNn4JB2kmNG2e33k8ONMyOB2t4cECLjSGOpOEOQVjaR9SCtZ4+/hc8HN
         4C2XzU752AtZFtwY9Ek6amm8lsxfOFYF4GBc0TJTnAT/dq7P8BqSt7ck4d+/NFYsDLM5
         om7Cp2EmNuDSjtOjiu96DDiCv7RDQU0QmclCto1Ubpq1rShvoV/q3CpVGmIf/pxcZVph
         pPlnyMWWO3pCw7X8m5PZEmuztgEoqWPAVNRtNqb2FTMEYm1cL0ON/tkVfeVa2yVl2hET
         Qpkc38i+91mcO0PYN9kdAjayaSAIBiqiozz3nLq/itOUISjoTN93CJ2IQUK0Gmg2Ba5J
         QU2Q==
X-Forwarded-Encrypted: i=1; AL+hErGo4AxBfDdFkbifSrddzsCnLThaSZWXMlhGYWfNZaD6VuW4nNLEvJDsrFN/OMg4bYNaCSHxLyvDm+Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uGUivLZTL1h+uHl1clKPVqyyRRW54a7QavWwFBpJkrAi1c/e6MM
	F/I/cwIX/UpJtUbUTQrV/objWSXcuLeQwtgV4yBeMP9o0lqxm/h47kGPOSIxCbEecYg2uw==
X-Gm-Gg: AZFdTZfWCmtw26ErG+lqZI2Q8aifCf0pmHBYTUcsWMIdPuV6pwt8r5BcH9PIl4rq37l
	+Rj2GPjwWsZ9ouK5nnkmNvGwj53jhKa5MM1DOzTaY8NYYT0WZRWWxFXjaPAA7iaO5yjv5vQ9t6C
	umNFUTtgJPymMnKbuMzvq43n/mUdbEXTcOWyZRrmaPq6H4hbcEsbkmpzsoY9fzcAB+hThf9p79A
	OtpRbL3wSuKf3TNpISOF8AtKDVpayvY+kB2WD898vjL5SdxNGbHQDLIoaE0llL34CVwa1iZXw6S
	unZjVDnR0V1dt6kxb5ub4Hp8lnMMmUv6xss1jRpUqO50HoWR3WxCPXJUGOjWUGRgjVflR+QcDRD
	fV2PLFjRVlGpfQ44c10hCPkYKOOjYRbo5t0+tl91Q46e5n9tQmjZcNcUdyMU723KeG8TYvbVAEv
	fpp99Mxmh+EF+F43on/FdvihwKriKtdF6CjUK/uAiGnbZAt2NBYLWR8w3SVi/0738bWShHF776T
	Jo13PAOhFLCligBwa1si8yEs1PjV78CDlwTMzwfJjrO3UdeWOvt/nC5g48JQVlWGRMb4A3tB67S
	Mm6CMBDJekuoTEG0uM9fhn4CeWSQH0Q8AystejI3IcwsRjrS0HV7vzyc3uOxiqk2t4pUnmTcBQp
	eLCrGHpXj
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr2688560c88.5.1797965930042;
        Tue, 22 Dec 2026 10:58:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33892034c88.9.2026.12.22.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:58:49 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
 <sashiko-outbox-283386@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_105851_379712_0AA8A1D9 
X-CRM114-Status: GOOD (  19.49  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1352297835412911366=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1352297835412911366==
Content-Type: multipart/signed; boundary="nextPartZU39k-pNRc-TbPaq6fIheQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject:  Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:11:02 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Is the dev field in struct zx29_pm_domain needed?  zx29_pd_probe() assigns
> it, but nothing reads it because zx29_pd_on() and zx29_pd_off() log through
> &domain->dev instead.

Ack, I forgot to remove that when I removed the custom devlink

> [Severity: High]
> Can unbinding the driver or unloading the module while a consumer is
> attached cause a use-after-free on zx29_pd?

As mentioned in the patch node, this is a known problem pending a fix in the 
mfd core.

If I temporarily let this pmdomain driver bind to the zte,zx297520v3-socsys 
compatible directly until the Ethernet-related reset driver is added, the 
issue goes away for now. It will come back again when I add a reset driver (or 
anything else in the grab bag of registers that socsys is).

> [Severity: Medium]
> Can registering the provider on dev->parent->of_node without
> GENPD_FLAG_NO_STAY_ON leave genpd->stay_on permanently true?
> 
> When this driver loads as a module after zx297520v3_crm has bound to socsys,
> socsys had no sync_state callback at probe time, so state_synced was never
> created and sync_state was never queued.  of_genpd_add_provider_onecell()
> only writes dev->driver->sync_state via dev_set_drv_sync_state().
> 
> If the domain was powered on at probe time and no consumer of socsys probes
> afterward, of_genpd_sync_state() never runs and genpd_power_off() keeps
> returning early because genpd->stay_on stays true.  The same happens after a
> child unbind and rebind once socsys has already synced state.
> 
> In addition, dev_set_drv_sync_state() performs an unlocked write to
> zx297520v3_crm.driver.sync_state, which is shared across sibling CRM
> instances.  Setting GENPD_FLAG_NO_STAY_ON or handling sync_state in the
> parent MFD driver would avoid sticking stay_on.
To be honest I don't fully understand what Sashiko is saying here. It seems 
that with some probe orders, power domains will remain enabled even if no 
consumer gets activated.

The GENPD_FLAG_NO_STAY_ON description doesn't sound like I want the flag, 
although I can't think of anything that would break either.

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqyFobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi/jIQAI94JDlgGmpvqTa6FR/w
pjfSJ8yO+IC7AZF34ZN3L8PxigGHbOLz0dNTLUPk7ryBeNiC8awBcPY7StEL+QQk
ND2Yxw/DjAnhk0Uix1fLg1sDro8mhIsSAvC0zUT47e0xRsy+AiDUIIvyAE8FJEF9
Fv6rWaavEYSi3JuZdC44ZZUrWaw8xGo1DVdV4hknYV16Mo5EpfZC0SeKxERmzQ6I
cRIUqOzIOznsaCyxokfq+sL8IODW9ImyDEedYVQaDpeAi1+PIzPo2Uao4SmOipmp
aoT7j5Y+t3iXW75PUHh10DViRdHvYft9mWHSgypNY1Swe1EBY/9V3W6B810Mu82r
CDpHOhK3zUdqqQg6Xc/2+bfG3cHpuR19Lf95GF0OxqrknDWpxyQqNvWeER4g9ISt
ykFvVCL0k87CoscAB/Kk9k+rAN5ESax3vg14kyEjoyk60wFtKKr5EegELOJXwAbR
y2o9boX2d7UxX7a3vAFWLGXrnMcXY9jtxURBkB7B39Imcij/5oMGZ65tOSFx1ayF
LB5A4SFHYhLUd2IsI0HC3Yz7Hu9l764XZ8+RiVlR/TKz20X4TXfi/F8lSWbK2JSa
hABGVsQOUtVSsI9UhUUDCUa3hOUIdr9wM8JBRnDopiPr5RFLpPnm/eN8ItGKNKWt
JnOPZ3mMYN6oLI59ANv8ytHk
=0dMM
-----END PGP SIGNATURE-----

--nextPartZU39k-pNRc-TbPaq6fIheQ--





--===============1352297835412911366==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============1352297835412911366==--




