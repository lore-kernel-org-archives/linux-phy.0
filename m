Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FA2606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 07:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePOUwGks;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtJF1lHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=+J5jx6o6ZRFY39r0NqmLVR8FIgAq1XHlgvMa6iNirWM=; b=ePOUwGkssceDxpuvNvKrWLL5YP
	KTECe19xZwOqKQE6PsNkTChWTsGoBM60N0+ygwype4Zs22nE9Gwu3Z6fO+p6D/HA44TZsCVQSdSrE
	3/xbhcZRCuZvLqCf1J0eiaOa5JTGoLQ4FwRMoYWMZUmjv8JhZFdXvpL7HmY8rqa5EVmeL9gcx6oA9
	iCqbYrZHP5D7LEOhIGSabuFOKO4kUYTO8lUxgQ3vWGJ8jUTUsqm1TyNjsxZqpTMfRFNVWoSHCp7A7
	nkJtS10AvKTZRHq563q1e+WD3C6EkC7Tltiti+KFnoTYP63dc2RI6lwWee3Qrx/HVTMDJwztRZETe
	JzooWmCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj1E-0000000CmUo-3zUS;
	Wed, 16 Dec 2026 07:01:44 +0000
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj1C-0000000CmTt-0O6T
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 07:01:43 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-920fed989b2so13718596d6.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 23:01:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404501; cv=none;
        d=google.com; s=arc-20260327;
        b=VNABYHar1yZ95KKfNHE7r5RdN+oE5ENb/KrUO0h7+F3QfpfoHWMAkF8DAwE/DYsvZm
         eeYJ3VKFOvNMNxYOymZedU+Xhs3Do+IcJ0bMtAL+eNxjFhe39tttamDhfDWZsO4pC+13
         hnliC/3Sw/h/5tMvaa1hP3IB9tbuMF2QewD22spbIoqhnF3hMOYwk1R3zS7CsT9MCv2u
         WQwLyhyad1k/FKGmhzyLzqY7UXzcq91M+NNG0tTzWzhh7mCtNMHrvLKDMKOMH9TBcO2t
         znKH+goIAoCYjkHyIHYlj+85wMrz/+aAW5kvNz9JHHhiShV2xSgjXCjJV+gbAj9Dw918
         Xi9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        fh=P7nZueJWHSiMDKhWB8Ag7PDTFo1H90drCTuXn0B2qZE=;
        b=fonfOboeriC84ycym2drdq5jytYvM12H7U62Sg9iSVhrjvm8DTowj6TI9Lre3vlXwG
         cVc4m6C3YoaW0MO2IsW2RBq81z04ZvUN7J6x1+1uDGYnsL1VyAGfRZbnvj/HL7I4tKBe
         3c32PDjcJc8mj9VeM5CRwkMAS0EVuksECjQpZdT1HBQkBvv3auNJqnsjCkV96bXXHBuf
         G13s5wPACELgnOtZ5GDX/jUlxZFWhh2octCVvjESLVbdLFfZr+UMEc27OveuqiynTG/I
         ire678irOZHocrxi6DJbUaf7ZgDExtRMSJeoKHmgX1Us4B5iKjk8sGe77FvkXS1r/LoV
         HxDw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404501; x=1798009301; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=PtJF1lHq6U21LtZ/ivnns17SRyOwtZptUBOzXyAIqQg7Djr0u7G5ireMKVrMaqrmdO
         BrL3PyKvMNEbKNSzqF+5KwU6amxXl+9humODvUJpzdgEjTjPp+YnS5tuCpa2OqU1yVFj
         10lzgfp4d0xEh6s8Xw8gZyks8kHE95+goc5+S539QYyhyY9NB2vdgFiLDf6HVE5jjQ4q
         2k6/MmXGfo63t+70kTP5tRpHv5wqBLWU0d/SWOyqlPptsxFm+otr4mL81AIUwK9obr8/
         HNPgUEOZHpjjTd4woaN7aAKUxAaSCxWiINBZnnTGnY2IGd9M1h/b5laT28NVTj1Sxl9M
         yzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404501; x=1798009301;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=sUeysM3AyvhV3fA973SuiIVAJ8pbA3cv5IaHWQLmDVtI9/Tx5uTgD37Mw15UhyvMeR
         cCQN8RjNlgRoGgkH6lIJq18ZOw3SHAzRwLtP3+pWV9okl5UoQpsy4izJ8eYq0ONg0ypL
         9oD7A/ZRgbyj7IURBhDcjPlYEtQPv6/Zg96j68kOZo4A0Zabf0TVQohdp0RWV6k0l7DC
         B4/iwm7g/ms+mqdgKMQPFILjik0MEz7B+TR0GhCS1WV40P4m/Og1xQLunYT7NGCfw+nX
         x2/rCJa6xL5y4Ymswf0PGRTPzFt/+ywGWEHgt3Urdpvx5TE+63PmIcdy/IpNFDwAse/N
         ufIg==
X-Forwarded-Encrypted: i=1; AL+hErHWsLnn5lLuUwtB6CRLc6nV2o+Visx6X/UcjMulF3jC9ETiVxjGhwkdFtB/B0tAw3PjINIZQEjlG4I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlvzbegLsSpvRJO2JhWxhTN0zvG2z2wg9kz1+vXn3vu//GQL9E
	5Z4sSjoU/3mKIiudBbAq0HqyhDLIVBst0zHOy5JY4l4eQcXrIQMrY6fqfLYhL0RTRXqREpJTBIY
	v/+8AugsBwpDJxd+c5zWAXRqtPLR+8Ks=
X-Gm-Gg: AZFdTZfOeaUXJlZPdOMnsvR5RqEdopmjw/NL6ybq4wAh8RjyCRZnpXqPcZv4VVh3R7L
	MzmagJkQAvSUKUo6DkeB/3r47XeSA6WYFiXGDQ36iCUDMbPwfbEdNdP/jFSHBIs6L3ZZ2Gf8ITS
	kN/pnFgpjG4eXr4IJJEOBxWE0UTG5aEs88y07//T24PvAWI0sc3X/6GVbn5jNHwAJJ/IltoTLw3
	w44swh2sR45pXHMBSDG7tYaHXOW6pwWfECSlDq8hD/reiMpGSJ0sH6GL2W+gmN/6ukADMMXbafD
	VXHZ6hZa6hzK9E8NCztCqRdIocsuxBQIJMoj3S/i6xwgDvkd0ZOwA4BMlkyLUGHyVm875ECrgzq
	j9tzQuAKilNQ9Q3TzjEDp03nL++WAjPtOW9lkyJRv6wgc+vTUAxGx3YF/gjs0uvI7eKv0EYpaP8
	sl+QRPMNakw+RT
X-Received: by 2002:a05:6214:45a1:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924355fe8d6mr34102156d6.7.1797404500619; Tue, 15 Dec 2026
 23:01:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124224318.227478-1-ansuelsmth@gmail.com>
In-Reply-To: <20261124224318.227478-1-ansuelsmth@gmail.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 08:01:27 +0100
X-Gm-Features: Aa3M54rlhh3OMmSb4HnklsCMgpy92wuleiBhvpHKyYGDo2wpUVoW6pFZw48dAIs
Message-ID: <CA+_ehUxWMHav_dNwpfnQe=t_cZYJjFMygXdaGQgiKQHVw-qN9Q@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] phy: airoha: add support for AN7583 PCIe PHY driver
To: Christian Marangi <ansuelsmth@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_230142_139529_B90980ED 
X-CRM114-Status: GOOD (  17.58  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mar 24 nov 2026 alle ore 23:43 Christian Marangi
<ansuelsmth@gmail.com> ha scritto:
>
> This small series introduce support for Airoha AN7583 Gen3 PCIe PHY.
>
> It's not possible to reuse the EN7581 code as the register changed between
> the 2 SoC and also the setup method changed (different calibration logic)
>
> Putting the PHY in a dedicated directory is also needed for other series
> current pending that will add USB PHY support.
>
> Also a dedicated schema is added as the register names is entirely
> different compared to EN7581.
>
> Changes v6:
> - Rebase on top of phy/next
> - Address suggestion by sashiko bot
>
> Changes v5:
> - Rebase on top of phy/next
> - Add Review tag
>
> Changes v4:
> - Add REGMAP_MMIO to kconfig
> - Better handle exit
> - Add additional info on QPHY usage
>
> Changes v3:
> - Improve example for Documentation patch
> - Deinit G3 PHY on QPHY error
>
> Changes v2:
> - Drop move patch (handled in different series)
> - Rework to regmap implementation
> - Rename files to more specific name
> - Add .exit logic
> - Drop QPHY in favor of external PHY handling
> - Update schema with new requirement and improve example
>   Link: https://lore.kernel.org/all/20260827122127.18874-1-ansuelsmth@gmail.com/
>
> Christian Marangi (2):
>   dt-bindings: phy: airoha: Document support for AN7583 Gen3 PCIe PHY
>   phy: airoha: add support for AN7583 Gen3 PCIe PHY driver
>
>  .../phy/airoha,an7583-pcie-gen3-phy.yaml      |  65 ++
>  MAINTAINERS                                   |   8 +
>  drivers/phy/airoha/Kconfig                    |  11 +
>  drivers/phy/airoha/Makefile                   |   1 +
>  drivers/phy/airoha/phy-an7583-pcie-regs.h     | 377 ++++++++
>  drivers/phy/airoha/phy-an7583-pcie.c          | 831 ++++++++++++++++++
>  6 files changed, 1293 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen3-phy.yaml
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie-regs.h
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie.c
>
> --
> 2.55.0
>

Hi Vinod,

any news for this? It does have review tag and no complain form the bot...
I also checked and there isn't anything to rebase for phy/next.

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
