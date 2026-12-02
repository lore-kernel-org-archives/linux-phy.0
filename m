Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D06D606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VADuXevf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iNWXNz66;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N44GBZ0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zumrZ+1GNlFRBWPFUoQcqpbgubZyzy1wo5B9d80Duo0=; b=VADuXevfLK0wO+GHxMgPSn62im
	N1xQ1vp8AXS5vZ1/rBPThTdoAHMMSI/d58F6ZuLl5CevEawsgInR7cxjWnHbWHNW9UzioX5nL7tdK
	QviqQ+9YZ4UAmRGJFiTbvz1puvkm4qxYgMxfryjN2Op79g+ORqc7EJ06B26ZyeZUUFb6Qw1ZgKpXy
	rEI/jiN2C5HwXy3ekJb4jHkDZrWf0s9OEMg9ZL454dbNVBQKFLDFmrVIOdhXO/g22uL3cWa/b8qlu
	aanYMG91iVwR1l8TjbI+mmBTX4hNf/Ql6elsa9G8elfii/QGe8+8qcEz3SrPnZu/EGvLcgNGNckz2
	EJjDGmNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk40-0000000BYan-48Ue;
	Wed, 02 Dec 2026 13:08:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk3z-0000000BYaV-3y55
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 13:07:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=; b=iNWXNz66jkI4EGHZTPGJFdtPdw
	cJoK7z6qaxk4crZXR7g9HbFNc7ms9Oag5pbWFNQlF0npnOCeIMAZo4cZvXeotTXruM7lxBMLxo4r2
	qR/Iuv2pbnwbMuOsXJ299jC4+TmpSZVbN0yjNm1kT/J5e9EPzsdnqwoWGzXXSrIu6JnL7ZB7E7YHr
	s8LLOiGA80CA89X+I0WycS6PZudZ1GQZSH4SkhLP1KGy9ivPx4N9ch2YWDY/T6v/YAeY2E3oZ8HeJ
	z5ifw10QDo5kbuodxxbHq6x2W0sbbYbwfBFT6vUiHd/YB6RWf83bRmRbKWa6b4UDWBoWH2HAqwwgQ
	5d+n7iNA==;
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk3w-0000000CIcj-22sD
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 13:07:58 +0000
Received: by mail-pj2-x0b.google.com with SMTP id d9443c01a7336-2f0440f49f4so90127085ad.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 05:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216870; x=1796821670; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=N44GBZ0TCdHqODQcYkqu9B2I19lqj8bIGsbvb7NGUkqfO1AZ4FjGtc2gmJRf1eT/H6
         gCG0wW+dSvyj46+fRNHyHMKMU0rw5cl+jpKIktD6JAc6aiTeOnDjWbCIquVV7nLLnza9
         C3zgzcrWfny8kEkr1O0S4k3+RW2iu3+Q/VGEck8jQyzXLYbVN376qZgpUDJvzYon0orA
         pX5mO5wXx+QyC4I0Blk36cLlCRVF4uAw5mZRRYR9w3lOEO9DQrVANxEeM2ylq0/OPNdW
         cxX99RqVCpqucdg/NNbDUuyW4+BdQ2ZEU+qLZ9Y2gI0LSQVbIfqUJWNh3TTw7VRWR9Oa
         ZHBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216870; x=1796821670;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMzNUYQjgWSkM8NoJo2VxES+vdrSn28f58+/esgexlY=;
        b=KDWXOdi8jk71qOMLF+uqVdk98XhUlIIxzs1pFZ1zHeeLtoW74QQMxbRFVkj9hnlFHG
         RUsIu0+F8XmoZnYJ2RshEHrmc6lT9vJSCkwDMKiYhZbdp6fQd3WZZoZojIILy372GKNw
         CeqWZzTLCmpfxVg3gx7A6xwcweUsBV8LNwAy2NUVjGYxlK1HfSXSkur8qYOsNBgPNYbG
         FF/q3A2dren1/1F564czriWzgDhXhTdOQkLYt2pHQG5PgnjqECGnzwowcDeAp27731A6
         KY1oTxuN4wHcn+FsmdtiqrDRHfLCN2dDXJFtSrLH7w8YTpOrqMVrybt7+mmrpW4ofHpH
         cnOQ==
X-Forwarded-Encrypted: i=1; AL+hErGocMncz3vFUcFqZN6vSxT8Rh+63i5ybL/H9NFrL32mtGAioMrL8W/69dooPVELFnQuBpDuQH8By+E=@lists.infradead.org
X-Gm-Message-State: APuU4Z/pNJ8UnWb52lTCcwao6phI687SC7C09RlNvjT/3Z7brngdXfMK
	b1tgtyy3sUl+8Njj7J+p4mfgG/Ar80rLYqYo+7ukhli8pjbWcYcWqTrC
X-Gm-Gg: AZFdTZfy0AcTWsQrUoiXwYY3/703NqWnA8SKlyU6STa9HGJ2dAoGFC3VMMv1i7XpSUd
	w0H58b3Qu0wD9sYYTkRYxCADazP9ZyCEwGZSGve+g2XwBAWjVQcS39AxkEUvc4ZRybMJHd/7BtH
	5QIPZ8pGgWd0kEmTfFxzDMTiMgQmJdKbxBEBjkg5YIjhWyAp3Schoa0nZk/yJAfv16xuvm4Kwe6
	mP1+Yw1YADXNRTpXuDfimAogtSVgT1HaZSXLTvIu5FVB6Wxf0HwnuANcjtasHRyJbhbERCr4Mng
	GFX1ENhx2VmcSkTzRBL9VEIVfD7P4cPR/4QFoRmu/9fsAnFvanUt1/qInoHRxOr+cr3+i0HDppk
	MiL14spyPbOC2IKR0wT3lWLwlGRMllksImqTyMIB2mK7xjxhWuHmOs8XcTKQRtoESqWZ2MKGHej
	L9ZH9boZ2bvBJzgLG5IbnkigN4fmk9ceAgUtl/qmDSTZF/fnCzg2eb/MIthL6BQieTCJpFqj8Kl
	Q2to/C6/h65De+Z8Vi+/J8dNMUODMZXYzOUqluU2iaW/EMOXskiSuBAjo7Vnz08du/DteQPtjmI
	7+nH2oUa0wFj1bN6A1LGZzuzxU7qBGO5mKbx
X-Received: by 2002:a17:90b:4e8f:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b41c959e46mr45557107a91.45.1796216870562;
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5a17a9bd1sm9206671a91.9.2026.12.02.05.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:50 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:44 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 03/16] dt-bindings: display: spacemit: add K3
 Innosilicon DP/eDP controller
Message-ID: <e4456300-9128-4a34-b951-e3991f598937@gmail.com>
In-Reply-To: <sashiko-outbox-239591@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-3-ce6cf7988202@gmail.com>
 <sashiko-outbox-239591@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_130756_537012_F3BD774D 
X-CRM114-Status: UNSURE (   6.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:38:02 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but DT binding schemas and example nodes place clocks
> and clock-names before interrupts, following the canonical property order
> (compatible, reg, clocks, clock-names, interrupts). Could interrupts be
> moved after clock-names in properties, required, and the example node?

Won't fix: as on patch 1, there is no such canonical order.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
