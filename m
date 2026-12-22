Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A76D606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 19:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ftWm06B6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb7wFzvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ca1ii2k72fQzeke4Zj4Y1VDxDUVnBLo00VDkb2EQJvQ=; b=ftWm06B68KKt8I/avoIapEJnqM
	gITBJ/uGX3UKCCr1qnAxQFcPCR17nU6VxDF553H3vQQeqMrATFOBaA09rx0yb1Hcmc5xo5uLWT+lf
	tJCC10jzIORwXJLLDW1UX4HXbonZDna+7zFsobnYkRbrVpjT0oExZOs6SDFDB33bJdiXcH+4dDaKm
	yq2n3D3ZP/MKewOEmJG5/1ZTzlck1Y3mZWvVzqxKiYHSlqz5H8GhcG8c1/tB5ydT1I8Dde4S97ZSC
	roRM091GDYmrT9P8c6tJYWsjj+EOu+MGiLs0KoFj7FLOCM4mQq3NNIzLGahdj0GN2xpuNkooLAmGn
	4Ck8J8UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Lk-0000000BLnV-2stX;
	Tue, 22 Dec 2026 19:16:40 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Li-0000000BLn9-3kho
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 19:16:40 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f7656669f6so7020065ad.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 11:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966998; x=1798571798; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=Tb7wFzvURA4E46YifgmiUX53otJoFLpaC/VjT8xQUliNpqa+t8VWPNMJwVxVk64QJw
         KkVHNpbeBpoBVjZGn319qJklLdVUc00tF/lUudTO1jXRZr0SyXHRGuTeCrE1/F/RHXIV
         XY/NXI/DTsIXB8E+nez9Fjb5pzcvWFxUgJ/mRrmmsPrwvlmVhl7q6pvr/03d9jc0l41y
         0dNJhTB9McqkvCVU1ZS6g9O2eVMbtUc8HpEeky/++A6Zw03c2wtO1AndpwhVAL+EoHBx
         6dGLCgJHr5fsxYPfGp491pqxVqxr57MvmY9um+WwwiTLaI3+8jckzARn+S0Q7QUOad5w
         5KPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966998; x=1798571798;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jzve5RSxSYWOVLkooB2FKyxd2zSGH2+SVHsAzHW2efQ=;
        b=19FQFkhKGm9WQe0ZTgs93K51oDPCImX/Das4+8BUlhpQAF6YibQHw3GUKS+zWq/O4K
         bIGK/e5HuAD5lzPMucTgP/ccG7W79QN+Iqhr7PRpGo4kNYPUgMZJGZDuMsFzO0QAnAFW
         rXmUay3MCdc0JCjKvqdDfl/eieOavdkkmWpBuiJzOhjrIWLVmgtlG31f0q70n6nN2vYw
         TGu8YI0AdCNE2iOLRFqN5l+uXho8u+WI43zWT5n8nXANuT+w5VxmChlZLRO6cr7ZmHNM
         00IL69em42xSMWXKurOcgFtku31Tpr8duJD8CQoiY0gyyGZBXqQsCZllctQ0CzHEhA9U
         3PPQ==
X-Forwarded-Encrypted: i=1; AL+hErE10qn8mUxlRLH1NCoauIzoJ7a8O3+UInT7fkF3kNUtQTQJYg1hx9AuTknb3rcZePWt32MwiauYsro=@lists.infradead.org
X-Gm-Message-State: AB4q+uG2GMBXTylmNdlYMQKjV6OiYtdODbA3DOutRkuycn8UiHYL720U
	M3qXvKyNXM47MNND+JXOiFR+So4OuZ1RR8N9PpqRoPTsETnMMko6bvV6
X-Gm-Gg: AZFdTZe2RBWbJyjItE0bK8uk6hCQAlyYKmFlbXGks+mAvxlc/1ioS/bjBtrC8jTiFQR
	+j3udfextbMBKeERAc6Q26KSdMt1eai1l4sr6Rs5uJWGIHqvYBOCZN1SGa/rog8iMoJTg7qTv8L
	uT5LbvkTKYR6A+iR/nayv5+23XhrPNdcT6vmiVMpN9O8ssZjk6otqJvn8mOVcgmQxrb3fmv6y5X
	mVo/l0d7n7MaAm5UZBLzXZ+SEecwWtvxg2jpqmU6IZe1f8AgnuE0Yr0ssfto+1pjNPDXs7Zw7tp
	EYkGvH3hMMKbcAIyhpYoy72tl5uKyx0A+ocAn7Ic2ST/4X0kfKKbsnDNdMP0wtQdK2U1uzOJHzY
	/Vtx7p1W5tNBu+zTr+qyALZd2YIBHN342+nJFbl/tegVUvzSwnwmLYn1Hxi4LdRNMCEbO1ZeeBk
	sgWnm+LoL5obyu2UA3Fy22UdCjIsm/4UKvyIuckgXYGL7CuSHE0Vibppt2Xcqilx9KYFLMY/dUl
	9b6yHfsglSHgnnAntQPFil4nQ5zl9RUL6FnJUoS0PB5mfyNfWXjHK5RduE9RipKJnteZpaPLACt
	jNK8AjPx5D71QhkWJEy8mUzJD0ADo7JKHbTfTgLGEzGaQiX/vQTth1rLBI3CBSM=
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr25451565ad.20.1797966997544;
        Tue, 22 Dec 2026 11:16:37 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm8912724b3a.51.2026.12.22.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:16:36 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org
Subject: Re: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's dwc2
 controller
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
 <sashiko-outbox-283381@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_111638_943465_C941232F 
X-CRM114-Status: GOOD (  15.13  )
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
Content-Type: multipart/mixed; boundary="===============5732692269341434491=="
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5732692269341434491==
Content-Type: multipart/signed; boundary="nextPartgitm1HOIRTqRcTwntn8BrA";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Date: Tue, 22 Dec 2026 22:16:10 +0300
Message-ID: <PD7XRT92Qfu6e5sfX04GfQ@gmail.com>
In-Reply-To: <sashiko-outbox-283381@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:01:50 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Should usb@1500000 include a SoC-specific compatible (such as
> "zte,zx297520v3-usb") before the generic "snps,dwc2" fallback?
> 
> Per Documentation/devicetree/bindings/writing-bindings.rst, SoC devices
> should use a SoC-specific compatible before any fallback.  With only
> "snps,dwc2", future kernels cannot match zx297520v3-specific quirks in
> dwc2_of_match_table without breaking DTB backwards compatibility.

I have no particular opinion either way. Having a zte,zx297520v3-usb 
compatible for quirks possibly discovered in the future sounds like a 
reasonable precaution.

Is the DTB backwards compatiblity concern true though? An old DTB that uses 
only "snps,dwc2" would not get a device specific quirk, but it would work just 
as well as it does before the hardware quirk was discovered and implemented, 
right?

I guess Sashiko is right re "writing-bindings.rst".
> - DO use a SoC-specific compatible for all SoC devices, followed by a
>   fallback if appropriate. SoC-specific compatibles are also preferred for
>   the fallbacks.

So I'll put a SoC-specific compatible in place in v3.

> [Severity: Low]
> Should usb@1500000 carry a phandle label and status = "disabled" here,
> with enablement and dr_mode = "peripheral" moved to the board dts?

I prefer to not add a phandle and extra enablement until I run across a board 
that does not have a working USB port or otherwise needs a custom 
implementation. It'd add extra code without a clear need that can be added 
later (the DTSI/DTS split and per-board enablement aren't ABI as I understand 
it). That's not a strong opinion though so I can implement Sashiko's 
suggestion if maintainers prefer it that way.
--nextPartgitm1HOIRTqRcTwntn8BrA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqzHobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi4TsQAJgyRPyVAK4AmpH0l+4E
RRBsnpPxGQEyA1+iUEmUDfSd8lYXIF8Lzsvc4sARO0dXPZ8IgTNtEVwMGnJt0EHd
jJAtAtvF4P/sLOI6Ba2JtFjzy4WBi24u5cxCPTS4j7qVZ+sc94joT6ifxLt6X/+p
Lv+PMsCFuEP0Ad0+X45bB12vTlW2JK2vvEBjfExUoXPTyI7HrTVakqesDDT18DaH
POFRe7KP1vcrGTlowt0xo8DuNvHm4vZqsNdFVE/KopTs8ztXVrtPWt9n7AER4oJ8
R2uooS5fktzYJZEzKsbsrKrebceYGfqAYdJGeVWcAaFGHE0GjcVbKZPnWJAA6t27
7g5lZAmN4KzdKO9nJOEcYBSimMq6DsmAhKHo32msy9WI7aQ7gZtWPXNm2k7w8GCZ
MO5cSlypDJOaNPRufpbA1cfLX2ttiZ4K0q+H19SjU1XbiiWlNickfM+HtqLCI4Ms
q15hVka6ZgU81gLInHQoRDlR/Svbh4XsGrLi0ts6NzKwc62VwjBrT9B3qi4T4zzk
o8NCZyvdzHRIw4J+DF2/K6J+IRbDR1BPFDRVoE1DQ7wp4eOSQyt76rpoBCQy9FLo
1VvScFD+gWfoQDe769HndOg8PnZziU/NMx+x1uc8KkzZAXNI49MRkz79AAfwl6Na
MmT2+VRACVplZinFgjtMNbyO
=hMba
-----END PGP SIGNATURE-----

--nextPartgitm1HOIRTqRcTwntn8BrA--





--===============5732692269341434491==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

--===============5732692269341434491==--




