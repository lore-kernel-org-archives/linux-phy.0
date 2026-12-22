Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68797606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 18:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p3IZM4Gd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWg2atOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=asMDl6iaDslnC8q11h0StDOmK9rV5TRhpe56AxNstpU=; b=p3IZM4GdPA5fbEcr4w/EMTx45F
	9Qnp3inIpm2ZX9QlI2oq1yixFJuIQJqR3mCPh8FifSPDiQItWU1MBKG1BnonWgesRuJa0mEdGq8vh
	ksu6M99HMDXyB4uImvC77oQILzXCUDJktpH+1AkIyJ7HWYUhFBi0rjjKB5DLdT2gWGTD2i/1CMmMQ
	whZpp9IecwimjkE/GZfKBhhb/YJfG47t9qqNPjKAXg+kag3NQkmCA/LG4b9XrVwT/u4g3G+YlDoCz
	J+u56gB45b1DdAydjw5CFHi4DizRAqjEaw0WOQNiUJ6epYYV9zSF8jF/P3/GAYXh4mg8aCjLTsgOE
	hCPBeVVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4n8-0000000BJKu-0fpv;
	Tue, 22 Dec 2026 18:40:54 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4n5-0000000BJKc-3bTN
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 18:40:53 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso638361a91.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964851; x=1798569651; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=QWg2atOI83Vt7cyK4KbvptTNW9wzfWanjQsY6/0VnxSGFtlLWCMDyhT6wwfxhgEcko
         JboTqWCwMVNDjjFgpACul+sl4YgAchMd/QkYyM/FRkTJngDNX9U1fqXi3qlrcuP9LaQ4
         L0W7Y5fPEoGJl3yCpJ1jYoJ3VjkMsQHllhUn6fvDyKSixlw/SHpnqCP3QvwP6cOfGQim
         iC0iMQ8Z2v4/OWFzkSbs0TefCbhTLeiUefVCl1phABC7SzEK0wUs4zXIRvmkB9ZS3fYB
         SuzzVdKIBoRk3c8e7xIHOdn2jthNy5V8vO1mFI+PgHvXL2byaaPBZC7qilZr4AVQwTfc
         Onxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964851; x=1798569651;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nWoDlwO6L50nTNrcOLg2Nb2LTcb7Rvoc8onfcaGZgTY=;
        b=XrQHqSiTjS5r6lx8LGHGTEqn5wdeyceYcW4SDs4wBYf1M53vkW9EMEH9IBHVCmMerb
         uHlKVjgqIuUm1JHvjZxab1sMoKsVk/38cO3RV4pXxxetC6KceMMP3LB75iYtaN3T8uaI
         Mr6QI/hrhOizekzaYJ+zpetxJQHcMIO9fR1Ee6vEW+n7RnPbLxaBZzxcwnY6nF1asv2d
         xdbI69cxVEPpfuEoYlmYPo3kh9Csm6+RX9dYdtgPtufnr31P5PAlQL6Crlw2mLZAq/dN
         YpAZkyzXsIbsggB4frGWAJtfes3zgYLumTtYqIfm7sxHucvMQD5/Pb6gfKyVttWbqTrb
         0Jjg==
X-Forwarded-Encrypted: i=1; AL+hErHKpXPratClneTf7IzgZBHy/9YSLxc9AQlFKFlncYLwUrmsQc7VHjNNbjuiplPjVunfey2bJxOOHWE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEB3owACIMFEF5ECkzejxxbcbhOJtrR0RfNeS+ArVpXo8FzQphb
	A71/3XiozomZrY9/jRlRQ2J3YF9LGIDVYXf+Fot6MU9ISeHlSV1IBkNl
X-Gm-Gg: AZFdTZfgIf/APu4DUbb4khHoCGMN/tepb/5uk1axWw7bv99M9YGbnmlvvwuCTvSaxvv
	py3oxhc/91BDx+AMfR0qYf47iDvTbijkkq+baj22+KddmtVVmxSYyDp5EvozCAxzsg2DwPFwq7z
	dlt3kcIxXtckLq54Pnh0gDEW4S6HEYl12BKiaSKdTiN0Q9AMy5Wd3gLQdceNZ8w6stROMHQPMhq
	s7j87U5aXtDR24HDdx+8xN1dDAo706pB7bqfT9LCKZ1J3euuOr4GpFMOwdlH0dmNxXLCe7oAeMp
	zd1otam7/vpFzs/DckXoweh66iAzTCFTzE+Wnhe0QSBv7d+jei2Ye87djTYThWWxnsnqdHwgpDz
	UZzBJr4avxmdbcMypnbgLo+meSxLlT/0dhi0FnAfkQW/mdCTplJcQhu7j+5dK21inpoFX1yrRM+
	Fi/dT3dJCZ3FPFjV4blNlZR7tQzKV/eXDGodW6Dfsl8CadUmoJMi5AdTylBwGu9Sqn0Gdyc4B1Q
	uX8PYQk7jN2WSAIkURwPCMU9ELGEcMRcMKVaTI84WYUs0aYe8MbS60M2+XBk5KkEYdm6nn8rtyt
	c2MLNmy1vG4951vxlebLn6XI0bvnpMREhrpKghwnyTYxzskLk6A4HGE9DE0k9do=
X-Received: by 2002:a17:90b:524d:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3bbbb4c6805mr2553240a91.36.1797964850760;
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm18050439a91.7.2026.12.22.10.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:40:50 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
 <sashiko-outbox-283369@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_104051_904476_C9BE4E3C 
X-CRM114-Status: UNSURE (   9.10  )
X-CRM114-Notice: Please train this message.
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
Content-Type: multipart/mixed; boundary="===============1603675596544539626=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1603675596544539626==
Content-Type: multipart/signed; boundary="nextPartdY8De-C4RV6VyN3pHyOm9A";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Tue, 22 Dec 2026 21:40:40 +0300
Message-ID: <WiwrFokmQWa2Qf9etqY5Bg@gmail.com>
In-Reply-To: <sashiko-outbox-283369@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 00:57:04 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:
> Since the zte,zx297520v3-socsys DT node is a flat syscon node, the power
> domain driver can bind to it directly for now and migrate to MFD without a
> DT ABI change once a second subsystem child driver is added.

I think this would work for me as long as switching to the MFD parent/child 
setup when I introduce the ethernet resets doesn't cause problems. I think the 
MFD and pmdomain changes will have to be properly synchronized, otherwise 
we'll have two drivers fighting over .compatible="zte,zx297520v3-socsys".
--nextPartdY8De-C4RV6VyN3pHyOm9A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqxCgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoiSFoQAKXzhIzTy89CCzyjjzFC
x404n3hs8B0m/U3Tsfe7n31rve4BQNP2sxe4ZGIz/skHGr1xtRbj4bBWnm/wkLc/
rKadPY1Ov33mDoi6DDnQJFJp330Yp+4AwvqD+fTn9E9n9Ps647ZBAYIQGB4BGZLc
RJYJtV8xupeCh6wgWRntjBG5yhywn7iVrE4Op6tU6x+wALpOsHv2QrpLMW1G39vG
zgEUFzaptsu5RDHjCAzAm8VYIfUySzBIR8FdgCxAy/go74igT9Nd5j5iRSJQpYwH
sYZHIY9AgrEl2Pyin8IV0bo97BTeTb3I01BaDNIdANokmb3VxylLuOXkNlbABxDC
YyC8d/mV3QKAnXC9oNVBL5hmKpns2J4ZWm6vKJsl66QUfw6WSrOyWtWN+hG0QzYW
mZG0sE8TYQpRBmVmjE93Odr05x1p0oSRKGNKDmW1pohlBHydL+SYELL++ign5Uh2
J137rx4YARBOCwkBIFmap3U820ElHq/YpwB0Scdsj3sPkktDKTIJUM1A6+Yr0ZcW
3PRdbDSCSehhRp8AhZuAAuxv7mtkHG0xfzAkUDMyvJXLQQThfsNbR3Es9mYD7PN1
eXkT2bzLAvaZ0xK8lXD4pNPmPxwzqi9947DqY/Vfiigs/a8Ci6WlKSYa9kX1DQj7
GpaaM9uk7A5p8718068X+YvU
=U2lJ
-----END PGP SIGNATURE-----

--nextPartdY8De-C4RV6VyN3pHyOm9A--





--===============1603675596544539626==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============1603675596544539626==--




