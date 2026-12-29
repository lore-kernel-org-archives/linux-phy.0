Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB548606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 29 Dec 2026 09:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2npsCu/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=8wH4Ulx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vlx/eCleIlCl9sLS8ImDDTKRKH/kmpjAc6kHID81n6k=; b=U2npsCu/dsKWVCO9mNQnU1Vhh/
	Aed8moynCYMhkNsXrtFKWr1p0WjuTGPJAhVcs+kAaTD9rqKs9K+M2PgENTWywSqYIX2s6elsm4mZK
	EodzvVzEQsjV2SHZZtnMGvckEfHfdDjNqG10OviXrz3XIbCWrPPKY4TuHdo6ZrltO0RCx+VB/O0pr
	bogJ//qQnzGLXwIrvUpHcMTpI4u+Bp+7v9lNwp0D1EVEPld2TiB2O2Z3uf5ToPoE2UVqLe9fkwxzD
	CNd9H73NbGO5EyeOgPg9pXxFoohe9l+V4TvKgQ+UmD9dPkqpKyi3L2k0WsFQ5T1CmdrWfbjrl0e+L
	anKUEbXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTuM-00000003lqX-1mSa;
	Tue, 29 Dec 2026 09:54:18 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTuJ-00000003lpC-04Sn
	for linux-phy@lists.infradead.org;
	Tue, 29 Dec 2026 09:54:16 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c55e785b41fso945029266b.2
        for <linux-phy@lists.infradead.org>; Tue, 29 Dec 2026 01:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798538053; cv=none;
        d=google.com; s=arc-20260327;
        b=M/A3cPbNp7ip18KHcY+3zbr3YJfqOQR9cFGgk7Hs5rkxA7xceAJ1kIb7J2NuOPM/Hx
         bAhiTUR2Bieo2BUQrSagz18BrBQ2xdTiq2rUEmTz3zdnozN7oXH7/wig1ig4h8YRaEqX
         bjArkCOxKmAq3vIHSVlCw0Z2tQjrHwdVE8c+08jAuVToi1mSvY85ce1gJfIgJNQSQ5g/
         H0AvwLPrZbaXhSxBeje37e51k5rZCmwdlQ1TgkuBv++Fgf07VASqm81kJRONduQTQjR2
         UXeFA5YYc1bQG7RlGQW1B9WiMF1q5z7PnyR5ZOuEzRC1jgp9hVOWD+OfAwpzT6lLeEjx
         guLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        fh=j1JcDk5iznxPiKpfFUdLiF3svRhgtX3/d9K7mfj/JT8=;
        b=MDeLs4jY87oZckd84WtUbYN91shFk5eiBkcsAnrf3j/UkuLK2OIuG52BHjdl16qbiQ
         34ssLWXizdvu8luQfeIqB+ctHroPMJEkRJZi2HFIW48NOYj6TP3ZU3g76VbIdGGHnnyO
         EKR1tiAIbTx5FjHWAWT8NQOc6qbF8lLrh1JGRmFFNwe3EN/cmMd+YXGHi7DLFcT/HgRy
         JReBT1Hxqdh6fRRbKKAl1DObgi2ZGKD48AUoiSu0sKQjHoN6v3nLBd0fGXnQ0jUf11mo
         Y1Nx9nmKliSkKQeWpZjRcWw+KzLr0+gciurm4pp4l7h5K56Y/Ai+SUKeFH8du2LWlYVB
         X4pQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798538053; x=1799142853; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=8wH4Ulx5j4og7jq0rWuGkdjBuzazuigeaXsP6CablH/AyNzPfR/Vk2R6GpAL4Y4wGG
         VW5dushj/iJal0gQhy7dueWCUBQDxbIqHaMcyxD2uNYjyT5/lqMU0/xfi55uG7UQflRi
         HwB/R6qraAyF5IQ/901amRhOHVc5/Wi9E15yxgZhHKO30kVMqJheWUKzQPB4y/Q/94UW
         Ny9yHe26DBPb6rqZ/PYVQfkEkiKV0ihcUQRAv04lvM0HYGLMkIES8lVKnRfdCME8WlDN
         yzq4MhmP3182Wx+XhnKH+aQ1ncPewtbxwFg3pubTqssGwTLR+rMlpC/7uRZEPSoLcz/P
         PmJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538053; x=1799142853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
        b=cohZ/Xen9QC07IJdGYlQDD1BLiKlgAQSyybYDJf0Kl3SpMSGcW0RZFVJgrc2xKFWJI
         wl8GiUH9xeAODgvfJWlOSCDD0UrsmZkrWz5XoKMmqKkAioIP08zfZ8H/E3E5pXOxiWFr
         guYvdqNwSv+MfvzjFtkG3c9Mbk4BEQMESzAnHMWtbv8h4M4paV/8+oc55NjY8so/1lZL
         XPb42dJGDqHHCL9goJGT3+9RGdKvTZKsgoTnZDyu9CpZ+Z9OR0PAWho/g2eFtKpzu+WI
         VWh3UqRigMNfVs6BGsDrj5g0MdLiVgWPVrHbX/uJpr5ldMtzSjAdu78mYnO+9i99dQID
         8jYQ==
X-Forwarded-Encrypted: i=1; AL+hErE0rn7DnXKJgTmmEVaQgEb5A+BylI41NjVqVBJaV7XupOIHQyb60yPlV+/hhGQz6RcYVyfn1tUK7yw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHR5UI/Vf+ZSGG2FQ+NA/qxRNuo4twMZjLEqP/rBDphXmxqUW8Y
	u1+mwgV0MlDhh4vIabrnrvT799fqup0/g8Kb3WD1eNcS9IMpo3CbKsS5l5AWnjRYfK2QGoMTg6z
	jxIZkVbd5qOIcq1oG/GfXZ1nZ2XBytuuEgIT4Nq3HXA==
X-Gm-Gg: AZFdTZfdEErQzXg3lTkKlg/bKo4pzZzyDkWPmd0sEgIAYuwVVTjoIv0KL5j8F1cEw7U
	0IZ6wzgHj+qfvZVVrMMZ8j2RpEYvrXniwHbgpHEipe5tgUS1cCa63bqLFp0iokGeGVJ46Pzxtzw
	eEj/0w+1AlxGlYrwTFWCBFwxa8xyIBhx4A4tZFFT2jXSagqfpwaqFEeWARKBlTSUB+MuWCNjaRx
	12pcZFUqk9qIh1Udp2fT7a5wc0SqErdnC6fkyzchPh1Lb4iufogxOPBPRdKz8ZB2WszmMqYv5oZ
	wwGu7sm25Hf2HDXAU6UkiMSPe4DF9XRFe370vDML2zSmp5KfHGZVs1p6gbhxoQHjiwWZGwYtbTV
	k6ZgvvQaCZINO2/8GXgx8QYvMyFT1loSNNW8eKhBsnVS1fffQoMKkYF3ngT+V/HvWE+QoA9W/Vi
	HGI/YS/8BdxSxmk0xxrfWmeWNb20JZq/kJusyq
X-Received: by 2002:a17:907:1611:b0:c56:cc8e:ea51 with SMTP id
 a640c23a62f3a-c59ea5d8a99mr1204203366b.6.1798538052684; Tue, 29 Dec 2026
 01:54:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net> <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
In-Reply-To: <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 29 Dec 2026 13:54:01 +0400
X-Gm-Features: Aa3M54rqg0OtCKQHW6Kkp0KeRQnQY-fGogPCw8X_cOBEgNCzpyStZkXKQZnbaU4
Message-ID: <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	dri-devel@lists.freedesktop.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_015415_103835_8E37BE27 
X-CRM114-Status: GOOD (  33.17  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGFtb24sCgpPbiBUdWUsIERlYyAyOSwgMjAyNiBhdCAxOjM24oCvUE0gRGFtb24gRGluZyA8
ZGFtb24uZGluZ0Byb2NrLWNoaXBzLmNvbT4gd3JvdGU6Cj4KPiBIaSBBbGV4ZXksCj4KPiBPbiAx
Mi8yNC8yMDI2IDk6MDYgUE0sIEFsZXhleSBDaGFya292IHdyb3RlOgo+ID4gVGhlIFBIWSBzdXBw
bGllcyBoYXZlIHNvIGZhciBvbmx5IHN0YXllZCBvbiBiZWNhdXNlIGJvYXJkcyBtYXJrIHRoZW0g
YXMKPiA+IGFsd2F5cy1vbiBvciBib290LW9uLCBvciBiZWNhdXNlIHRoZSByZWd1bGF0b3IgZHJp
dmVyIGZhaWxlZCB0byByZXBvcnQKPiA+IHRoZW0gYXMgZW5hYmxlZC4gT25jZSBhIHN1cHBseSBy
YWlsIGlzIHJlcG9ydGVkIGNvcnJlY3RseSBhbmQgbm90aGluZwo+ID4gaG9sZHMgaXQsIHRoZSB1
bnVzZWQgcmVndWxhdG9yIGNsZWFudXAgc3dpdGNoZXMgaXQgb2ZmLCBldmVuIHdoaWxlIHRoZQo+
ID4gUEhZIGRyaXZlcyBhIGRpc3BsYXkuIE9uIFJLMzU3NiBFVkIxIHRoaXMgY3V0cyB0aGUgUEhZ
J3MgMC43NVYgcmFpbAo+ID4gdW5kZXIgYW4gYWN0aXZlIEhETUkgbGluazogdGhlIGRpc3BsYXkg
bG9zZXMgaXRzIHNpZ25hbCBmb3IgZ29vZCwgYW5kCj4gPiB0aGUgc3lzdGVtIGxvY2tzIHVwIG9u
Y2UgdGhlIGRpc3BsYXkgZ2V0cyBzd2l0Y2hlZCBvZmYuCj4gPgo+ID4gR2V0IHRoZSBzdXBwbGll
cyBhdCBwcm9iZSwgYW5kIGtlZXAgdGhlbSBlbmFibGVkIHdoaWxlIHRoZSBQSFkgaXMgaW4KPiA+
IHVzZSwgaS5lLiBydW50aW1lIHJlc3VtZWQgYWxvbmcgd2l0aCBpdHMgY2xvY2tzLiBCZXNpZGVz
IHRoZSBQSFkgY29yZSwKPiA+IHRoZSBjbG9jayBmcmFtZXdvcmsgcmVzdW1lcyB0aGUgUEhZIGFy
b3VuZCBpdHMgY2FsbGJhY2tzLCBzbyB0aGlzIGFsc28KPiA+IGNvdmVycyB0aGUgUExMIGJlaW5n
IHVzZWQgYXMgYSBjbG9jayByZWdhcmRsZXNzIG9mIHRoZSBQSFkgb3BzLAo+ID4gaW5jbHVkaW5n
IHJhdGUgY2hhbmdlcyBvbiBhbiB1bnByZXBhcmVkIGNsb2NrLgo+ID4KPiA+IEFkZGl0aW9uYWxs
eSBrZWVwIHRoZSBzdXBwbGllcyBlbmFibGVkIHdoaWxlIHRoZSBQSFkgaXMgaW5pdGlhbGl6ZWQs
IGZvcgo+ID4gY29uc3VtZXJzIHdoaWNoIGRlcGVuZCBvbiB0aGVtIGV2ZW4gd2hpbGUgdGhlIFBI
WSBzaXRzIGlkbGUsIHN1Y2ggYXMgdGhlCj4gPiBIRE1JIGNvbnRyb2xsZXIsIHdpdGhvdXQga2Vl
cGluZyB0aGUgUEhZIGNsb2NrcyBydW5uaW5nIGZvciB0aGVtLgo+ID4KPiA+IFNpZ25lZC1vZmYt
Ynk6IEFsZXhleSBDaGFya292IDxhbGNoYXJrQGZsaXBwZXIubmV0Pgo+ID4gLS0tCj4gPiAgIGRy
aXZlcnMvcGh5L3JvY2tjaGlwL3BoeS1yb2NrY2hpcC1zYW1zdW5nLWhkcHR4LmMgfCA0NyArKysr
KysrKysrKysrKysrKysrKysrLQo+ID4gICAxIGZpbGUgY2hhbmdlZCwgNDYgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbigtKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9yb2NrY2hp
cC9waHktcm9ja2NoaXAtc2Ftc3VuZy1oZHB0eC5jIGIvZHJpdmVycy9waHkvcm9ja2NoaXAvcGh5
LXJvY2tjaGlwLXNhbXN1bmctaGRwdHguYwo+ID4gaW5kZXggNTE1NjQ2ZjljYjY0Li5kYmZhN2U4
ZTUzYzkgMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2NoaXAt
c2Ftc3VuZy1oZHB0eC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9yb2NrY2hpcC9waHktcm9ja2No
aXAtc2Ftc3VuZy1oZHB0eC5jCj4gPiBAQCAtMjAsNiArMjAsNyBAQAo+ID4gICAjaW5jbHVkZSA8
bGludXgvcG1fcnVudGltZS5oPgo+ID4gICAjaW5jbHVkZSA8bGludXgvcmF0aW9uYWwuaD4KPiA+
ICAgI2luY2x1ZGUgPGxpbnV4L3JlZ21hcC5oPgo+ID4gKyNpbmNsdWRlIDxsaW51eC9yZWd1bGF0
b3IvY29uc3VtZXIuaD4KPiA+ICAgI2luY2x1ZGUgPGxpbnV4L3Jlc2V0Lmg+Cj4gPgo+ID4gICAj
ZGVmaW5lIEdSRl9IRFBUWF9DT04wICAgICAgICAgICAgICAgICAgICAgIDB4MDAKPiA+IEBAIC00
MTgsNiArNDE5LDcgQEAgc3RydWN0IHJrX2hkcHR4X3BoeSB7Cj4gPiAgICAgICBzdHJ1Y3QgY2xr
X2J1bGtfZGF0YSAqY2xrczsKPiA+ICAgICAgIGludCBucl9jbGtzOwo+ID4gICAgICAgc3RydWN0
IHJlc2V0X2NvbnRyb2xfYnVsa19kYXRhIHJzdHNbUlNUX01BWF07Cj4gPiArICAgICBzdHJ1Y3Qg
cmVndWxhdG9yX2J1bGtfZGF0YSAqc3VwcGxpZXM7Cj4gPgo+ID4gICAgICAgLyogY2xrIHByb3Zp
ZGVyICovCj4gPiAgICAgICBzdHJ1Y3QgY2xrX2h3IGh3Owo+ID4gQEAgLTQzMCw2ICs0MzIsMTEg
QEAgc3RydWN0IHJrX2hkcHR4X3BoeSB7Cj4gPiAgICAgICB1bnNpZ25lZCBpbnQgbGFuZXM7Cj4g
PiAgIH07Cj4gPgo+ID4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgcmVndWxhdG9yX2J1bGtfZGF0YSBy
a19oZHB0eF9waHlfc3VwcGxpZXNbXSA9IHsKPiA+ICsgICAgIHsgLnN1cHBseSA9ICJhdmRkLTB2
NzUiIH0sCj4gPiArICAgICB7IC5zdXBwbHkgPSAidmRkaW8tMXY4IiB9LAo+ID4gK307Cj4gPiAr
Cj4gPiAgIHN0YXRpYyBjb25zdCBzdHJ1Y3QgbGNwbGxfY29uZmlnIHJrX2hkcHR4X2ZybF9sY3Bs
bF9jZmdbXSA9IHsKPiA+ICAgICAgIC8qICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8
ICAgICAgICAgICAgICBwbXMgICAgICAgICAgICAgfCAgICAgIHNkbSAgICAgICB8ICAgICAgKi8K
PiA+ICAgICAgIC8qICAgICAgICAgcmF0ZSwgbGNlbiwgcGllbiwgY2tlbiwgbWRpdiwgbWRhZmMs
IHBkaXYsIHJkaXYsIHNkaXYsIGRlbm8sIG5zaWcsIG51bSwgc2RjbiwgKi8KPiA+IEBAIC0yMjAw
LDcgKzIyMDcsMjkgQEAgc3RhdGljIGludCBya19oZHB0eF9waHlfdmFsaWRhdGUoc3RydWN0IHBo
eSAqcGh5LCBlbnVtIHBoeV9tb2RlIG1vZGUsCj4gPiAgICAgICByZXR1cm4gcmtfaGRwdHhfcGh5
X3ZlcmlmeV9kcF9jb25maWcoaGRwdHgsICZvcHRzLT5kcCk7Cj4gPiAgIH0KPiA+Cj4gPiArLyoK
PiA+ICsgKiBDb25zdW1lcnMgbWF5IGRlcGVuZCBvbiB0aGUgUEhZIHN1cHBsaWVzIGJleW9uZCB0
aGUgUEhZIGJlaW5nIGluIHVzZSwgc28KPiA+ICsgKiBrZWVwIHRoZSBzdXBwbGllcyBlbmFibGVk
IHdoaWxlIHRoZSBQSFkgaXMgaW5pdGlhbGl6ZWQgYXMgd2VsbC4KPiA+ICsgKi8KPiA+ICtzdGF0
aWMgaW50IHJrX2hkcHR4X3BoeV9pbml0KHN0cnVjdCBwaHkgKnBoeSkKPiA+ICt7Cj4gPiArICAg
ICBzdHJ1Y3QgcmtfaGRwdHhfcGh5ICpoZHB0eCA9IHBoeV9nZXRfZHJ2ZGF0YShwaHkpOwo+ID4g
Kwo+ID4gKyAgICAgcmV0dXJuIHJlZ3VsYXRvcl9idWxrX2VuYWJsZShBUlJBWV9TSVpFKHJrX2hk
cHR4X3BoeV9zdXBwbGllcyksCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IGhkcHR4LT5zdXBwbGllcyk7Cj4gPiArfQo+ID4gKwo+ID4gK3N0YXRpYyBpbnQgcmtfaGRwdHhf
cGh5X2V4aXQoc3RydWN0IHBoeSAqcGh5KQo+ID4gK3sKPiA+ICsgICAgIHN0cnVjdCBya19oZHB0
eF9waHkgKmhkcHR4ID0gcGh5X2dldF9kcnZkYXRhKHBoeSk7Cj4gPiArCj4gPiArICAgICByZXR1
cm4gcmVndWxhdG9yX2J1bGtfZGlzYWJsZShBUlJBWV9TSVpFKHJrX2hkcHR4X3BoeV9zdXBwbGll
cyksCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBoZHB0eC0+c3VwcGxp
ZXMpOwo+ID4gK30KPiA+ICsKPiA+ICAgc3RhdGljIGNvbnN0IHN0cnVjdCBwaHlfb3BzIHJrX2hk
cHR4X3BoeV9vcHMgPSB7Cj4gPiArICAgICAuaW5pdCAgICAgID0gcmtfaGRwdHhfcGh5X2luaXQs
Cj4gPiArICAgICAuZXhpdCAgICAgID0gcmtfaGRwdHhfcGh5X2V4aXQsCj4gPiAgICAgICAucG93
ZXJfb24gID0gcmtfaGRwdHhfcGh5X3Bvd2VyX29uLAo+ID4gICAgICAgLnBvd2VyX29mZiA9IHJr
X2hkcHR4X3BoeV9wb3dlcl9vZmYsCj4gPiAgICAgICAuc2V0X21vZGUgPSBya19oZHB0eF9waHlf
c2V0X21vZGUsCj4gPiBAQCAtMjQ4MCw2ICsyNTA5LDcgQEAgc3RhdGljIGludCBya19oZHB0eF9w
aHlfcnVudGltZV9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikKPiA+ICAgICAgIHN0cnVjdCBy
a19oZHB0eF9waHkgKmhkcHR4ID0gZGV2X2dldF9kcnZkYXRhKGRldik7Cj4gPgo+ID4gICAgICAg
Y2xrX2J1bGtfZGlzYWJsZV91bnByZXBhcmUoaGRwdHgtPm5yX2Nsa3MsIGhkcHR4LT5jbGtzKTsK
PiA+ICsgICAgIHJlZ3VsYXRvcl9idWxrX2Rpc2FibGUoQVJSQVlfU0laRShya19oZHB0eF9waHlf
c3VwcGxpZXMpLCBoZHB0eC0+c3VwcGxpZXMpOwo+ID4KPiA+ICAgICAgIHJldHVybiAwOwo+ID4g
ICB9Cj4gPiBAQCAtMjQ4OSw5ICsyNTE5LDE5IEBAIHN0YXRpYyBpbnQgcmtfaGRwdHhfcGh5X3J1
bnRpbWVfcmVzdW1lKHN0cnVjdCBkZXZpY2UgKmRldikKPiA+ICAgICAgIHN0cnVjdCBya19oZHB0
eF9waHkgKmhkcHR4ID0gZGV2X2dldF9kcnZkYXRhKGRldik7Cj4gPiAgICAgICBpbnQgcmV0Owo+
ID4KPiA+ICsgICAgIHJldCA9IHJlZ3VsYXRvcl9idWxrX2VuYWJsZShBUlJBWV9TSVpFKHJrX2hk
cHR4X3BoeV9zdXBwbGllcyksCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
aGRwdHgtPnN1cHBsaWVzKTsKPiA+ICsgICAgIGlmIChyZXQpIHsKPiA+ICsgICAgICAgICAgICAg
ZGV2X2VycihoZHB0eC0+ZGV2LCAiRmFpbGVkIHRvIGVuYWJsZSBzdXBwbGllczogJWRcbiIsIHJl
dCk7Cj4gPiArICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4gPiArICAgICB9Cj4gPiArCj4gPiAg
ICAgICByZXQgPSBjbGtfYnVsa19wcmVwYXJlX2VuYWJsZShoZHB0eC0+bnJfY2xrcywgaGRwdHgt
PmNsa3MpOwo+ID4gLSAgICAgaWYgKHJldCkKPiA+ICsgICAgIGlmIChyZXQpIHsKPiA+ICAgICAg
ICAgICAgICAgZGV2X2VycihoZHB0eC0+ZGV2LCAiRmFpbGVkIHRvIGVuYWJsZSBjbG9ja3M6ICVk
XG4iLCByZXQpOwo+ID4gKyAgICAgICAgICAgICByZWd1bGF0b3JfYnVsa19kaXNhYmxlKEFSUkFZ
X1NJWkUocmtfaGRwdHhfcGh5X3N1cHBsaWVzKSwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBoZHB0eC0+c3VwcGxpZXMpOwo+ID4gKyAgICAgfQo+ID4KPiA+ICAgICAg
IHJldHVybiByZXQ7Cj4gPiAgIH0KPiA+IEBAIC0yNTU3LDYgKzI1OTcsMTEgQEAgc3RhdGljIGlu
dCBya19oZHB0eF9waHlfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiA+ICAg
ICAgIGlmIChyZXQpCj4gPiAgICAgICAgICAgICAgIHJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwg
cmV0LCAiRmFpbGVkIHRvIGdldCByZXNldHNcbiIpOwo+ID4KPiA+ICsgICAgIHJldCA9IGRldm1f
cmVndWxhdG9yX2J1bGtfZ2V0X2NvbnN0KGRldiwgQVJSQVlfU0laRShya19oZHB0eF9waHlfc3Vw
cGxpZXMpLAo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmtf
aGRwdHhfcGh5X3N1cHBsaWVzLCAmaGRwdHgtPnN1cHBsaWVzKTsKPiA+ICsgICAgIGlmIChyZXQp
Cj4gPiArICAgICAgICAgICAgIHJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAiRmFpbGVk
IHRvIGdldCBzdXBwbGllc1xuIik7Cj4gPiArCj4KPiBJJ2QgcHJlZmVyIHRvIGVuYWJsZSB0aGUg
c3VwcGxpZXMgYXQgcHJvYmUgdGltZSwgbm90IGluIHJ1bnRpbWUgb3BzIG9yCj4gcGh5X2luaXQv
ZXhpdC4gVGhlIEhEUFRYIFBIWSBQTEwgY2FuIGJlIHVzZWQgYXMgYSBWT1AgY2xvY2sgc291cmNl
IGV2ZW4KPiB3aGVuIEhETUkgaXMgbm90IGVuYWJsZWQuCgpUaGF0J3MgaW50ZXJlc3RpbmcuIEkg
cHJlc3VtZWQgdGhlIEhETUkgUEhZIFBMTCBpcyB0aWdodGx5IGNvdXBsZWQgdG8KdGhlIHJlc3Qg
b2YgdGhlIEhETUkgcGlwZWxpbmUuIFdvdWxkIGl0IGFsc28gd29yayBmb3IgZHJpdmluZyB0aGUg
Vk9QCnBpeGVsIGNsb2NrIHdoaWxlIG91dHB1dHRpbmcgdmlhIERQLCB3aXRoIEhETUkgZWl0aGVy
IGRpc2FibGVkIG9yCmRyaXZpbmcgYSBUTURTIGRpc3BsYXkgd2l0aCBhIHN5c3RlbSBQTEwgYXMg
aXRzIGRjbGsgc291cmNlPwoKTm9uZSBvZiB0aGUgZXhpc3RpbmcgYm9hcmRzIGVuYWJsZSB0aGlz
IHNjZW5hcmlvLiBJZiBpdCdzIHBvdGVudGlhbGx5CndvcmthYmxlIEknZCBsb3ZlIHRvIGdpdmUg
aXQgYSB0cnksIGFzIHRoYXQgd291bGQgb3BlbiB1cCBzb21lIG11Y2gKbmVlZGVkIGZsZXhpYmls
aXR5IGZvciBEUCAoZXNwZWNpYWxseSBvbmNlIHdlIGdldCB0byB0aGUgTVNUIHN1cHBvcnQKZW5h
YmxlbWVudCkuCgpCZXN0IHJlZ2FyZHMsCkFsZXhleQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
