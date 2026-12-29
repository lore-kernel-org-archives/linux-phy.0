Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3C1606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 29 Dec 2026 14:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pnsLRXc7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wnryA4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=znsWrvTqZC79vJCXnVQ3kOo8W2UBfx0ES8qxf3i+dKs=; b=pnsLRXc701l0tbBoDxtdULuBoG
	ivXkdkeJBMj6ls7idb5ZlFOsAlrZRhADgb8kgfI1qDcFe2sR71FoXqG9JPOPqlsNehZ2TfcRh+3rJ
	fcF2zg/9urcDXSCUx1SyVcV6Ewu5hYzLmnDom/DChnO+BRL+lEicQeCGIMaPucH65S14pX7tjv/sS
	7Y29aA2RxQHbwv4vVrhdRCn5He0FRNa4HvMOrTs6O9epOX31YP5LAzT0EIGUL0UsMFIc1GDewt6SH
	ULlw3ryC5LlpHh9xFw/P4oYR5Gvy036nBa9E6vnjJleqjd4VCcZzZalVHB37s8YY2dlsWbmdUT5pG
	qbFZmg9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXu4-000000043QW-2a3M;
	Tue, 29 Dec 2026 14:10:16 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXu2-000000043Pz-0v0d
	for linux-phy@lists.infradead.org;
	Tue, 29 Dec 2026 14:10:15 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b8fcc245baso55917147b3.0
        for <linux-phy@lists.infradead.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=l7wnryA4y4PsLPBfz+WBrLzTrH/rJ3qqxrgNha+BGDCsbEI2WuRdOEiRXUhXqxA7ky
         Ej6NCOrGk1KCS6EuefMfmzFnTXUd5XrmVF2BUxYBA8K4DG4IcWA+ng5IbV2PRtIpKfj3
         gfte3PkPzdcgPDugKWcHls1n99Zzt2t3z/baFmh+fGwRHWB3RWsZ0isa+C1nofVY/lUZ
         FfZdF3PuaNqO1pvtPZVPwQBEvwrleSADZLo8GQWddT9bEgCVlzBKAmVEKUNrcRuD0khf
         IrvIh+NCdWDQ5TUZXHn93TbAUtaE0OgpJK5dBwFOX7a37AHkts7Y/MxAhEs7tmjPRXY4
         NeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=RKoVbXOdaKa3j9FviBDafZJnOQ7feydm49ghSggMqxuF+eZ18n21o77qDJKjlY6nq5
         SqpUWw5nZ+f163jivAQF84D3iE1zY42j3vG2qV+SRzP63z7t7L9ZYjtYJ2ucOtRhxFzB
         MVlFqx5COwgvdWCGrLwXqCYitfuxHz45ZygRMdAf6MCtT9vIzhZPQz8TUjyLjbzgeWUc
         9JJkB9yxzMfh7ce+P5PSOEwmsyR9pvSL4/U47J7vqh6SkjUAjvnYGN9P1I2e7B1zcPVC
         mOayu4vegiW/s8OVAzQrLQRFVm9h+hiNu/A8U9qLS1z5AtETZL1wkfxuITiyWqX/otKu
         vlUw==
X-Forwarded-Encrypted: i=1; AL+hErFnWE8Cvh7IxbqLAQjaSuA7tRrneiZ4O9lIyAUjYlQd8zbiGOcbo3atKUpi2JHJIN+3BQ5PW4kTiEk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHoSOoS/IwGSmplnhVhTgFhsozhayLGKVWiUEvJ0rXQA2dQFLVw
	vrAa2VTFewaGC/1mvCZvGa27H+51+yX65lTsdh314D3V0tDSc8FzmXhe
X-Gm-Gg: AZFdTZfvNOUQU9cllxBwr/2y9QkOFX2jz0gLVO8LYe4+N31Q68wYVLdZvfJqmpKaUTU
	6j7/zK5lGcV268FlWIRCK30Egb+tYCAokyATKjr+oHbzwluVjX/fmkkol6k6KjTzZOTLnZYOdLh
	jAyxghkK3ntTloiUnbtYI08cBqYCFHRPj5SWwnAhtkZRL5d/qqLTRVvSWiY6hgZsrdcEBO8BgSH
	ARawQ2y6qeKCK4tsnvj1fNjN90QR2bATUiWMYM1cXPDarWwwdrQrjgBl1jb6pnihi7DBNN34sdB
	bIMF0fNTYrWcTFO4tFTf8jzmGeq6FQwY7DKfQp9u+a/gQjUL+2hR4ilVJGpijMOfUClqvVnZI55
	3KqZ9y0ian7wS3HwV03BnPfxNvFIC3xVv1VOEFR6dAZRfNX+xOw2OSs70Iy41aNityUG2Pxm0Pv
	wiSVWrv0ASdD8Tana0i2v8SVKaJJGTL17OZuuk1dpc7MwvDfaUXee6B1OQeZFDpPxtmgbz2Ajl8
	TMUPoxeaFm/AcY1HuTnfwkzbRkIzov9RTxTQaKtO8NRlzqWcO7Og+O8TOt5Y1tqW8zpmSAGN1aN
	0sMUylQWlFwLiCI5zXTTpMHcHgTPGq53jNC4HIdgDZeUnwE=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_061014_267390_F6E841B2 
X-CRM114-Status: UNSURE (   7.17  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
