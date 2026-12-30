Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67642606A69C
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 10:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V7AxFaHh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UWiNC/H5fMEKDXZBz/bhNMBT809DG44BohYZwhmqgcE=; b=V7AxFaHhFvmKvX9sjN5j/h4L3Q
	zp1gkIF6vvkkrZWMUArDILqpEzPUpTRTuFmaPM9Q7ZYmwyGzqPTUsdySrqoEl0Azr0Ty6IbJUDB4i
	AWZRBaRuXVUfhe0aNqNhxXoUl8mToknsMtdipmKN/+tA6g9g+95XRULiY+lbQip210ThLjkA+7yh5
	B4J/jJCA9diVdxXor9g3pgR6dZn3JsolZmjKVHbgOOD/MZnyDC5yV09LzvoPwLq1Npm69cxe8whQW
	JltvCJUEHvTVPwfAyCY0Wruf4uCYpnG2v6if9O8F/Nbrpu5J+pPI1DWHEDVf9SF4XcLY5WOU6TD7c
	d4yFRUdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqt8-00000005PZb-2rXN;
	Wed, 30 Dec 2026 10:26:34 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqt6-00000005PZ2-39Gn
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 10:26:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798626391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=IkjKdAvq8dmNiNOI+6xOqk8GGhM3zE07BwE7YPtRBSPYFKiForcSeuGzP+0phFA2azrn7+
	RoHDxvA1bxeTOQaEFNGW/TZKhpXXYEfFtXs6GdCzI2Z6n7NQtzREl8rziUbep+/Y9stei2
	vQPehdLnrn2ghWljZONJcVI3tXpRvP8=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-u73EVgi9MSSJU-jUqO2MGw-1; Wed, 30 Dec 2026 10:26:29 +0000
X-MC-Unique: u73EVgi9MSSJU-jUqO2MGw-1
X-Mimecast-MFC-AGG-ID: u73EVgi9MSSJU-jUqO2MGw_1798626388
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso713223066b.1
        for <linux-phy@lists.infradead.org>; Wed, 30 Dec 2026 02:26:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626388; x=1799231188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=lpBhrU7dlXgUkop9u2X+9kWRiNRAQt/b+cTleLsMF1F8WWpo2EFNKx0CE1Z/UC4f7G
         OMUb4QJIMevYqRhX5diBpgOTPy8jOkbmYwgvM1YxBsIRStcjAMdUgv6EVyBwbtr64Lrn
         NSABfRECMPtoa0//0RtrUcLrDz7+hxJpcp7ljygK2lyLIkJgqHvzQF759Jd56kI9tjsR
         6QpP3cbDqidvLGZbhtrIG1354f5x+FbMj48bGMP/ftf24yZqh2eRAfjBvQnhQbr5Poko
         cjmTs63DxLoiR3Je1TQ6u69cCne0U33/vv6E2+aTq9DFLPgZbww52vXHp/1C/lNwj1Zq
         tnLw==
X-Forwarded-Encrypted: i=1; AL+hErGhe5cvVTtBa79qEE42KLavwgqb4xrYDlZ5Xjt/+G/QtZ0iuWV3OoOMf7cbo5hjZduaU1Qd/O3DFnQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uH903tDxFS7jya5+WOC2MZIM6KQA6lfEPatmrf5sXtvo+dKgUme
	UtMqvl5IAwkW1Z6eNSr40ZjvWkCPkV3TC1ZrmrxFcJ7q1iHYJ4ic45Huae3tzf8kBVrCtpz0HDG
	FJFFhIbnCr06znkc1pH7zyAAy4bfphKGLrN8CGk5y+V4HqYGTyC5c5K/e/ahpNsCSShM=
X-Gm-Gg: AZFdTZe/UlvZInDbPBTshX/otDgzlomipsRvdOXlceHp9J8Zp0UzGbYG3NPHYvssetD
	FWUhnNsTZN55Fb4rfSMThoAV0SpY3D8ZwoABJ/tuMznX05sc9gkOoZu/UufTfkga670BJfYhQdK
	IYd9oQt03rqPvY6MEez+GVp1au9RlUxRxehb+UNR0Bt4y/wmC6LS+n9I5PqLJ6zm6/FrYY1eiLH
	5TI1LbChUMAsG2kI1znbMQx/0Jjt3gWt7ADaRov2sIy5YVHc7rycEUSeO3pVD3jOAs6RyS3zJom
	r4cpfafTVr0EzXz5r/jGVIdfN8cdfREuIFrnxZnze2bGcf3usj1opD6N7WvwJLoZRd0eHHcdaCX
	hvYO+3L5q+rjv6Sp0ykHf+0ixmp3wLtUk70BQ8A4tEYZR7j0E8oR3q6KiJY663/htwCsx+5gaqu
	nrdj00rk4K7tGyavAblT9AEuTv7yJGuaFaQRZMKIyDeP7wSeB2lTUBqyXM0X8bo08iJph7KyV0K
	nHa9n66U78HVWe65T0niGKPTDTmoSNTNGVzdgNyyTJSlnmtj5/MuMMQ3pZL0llrRw==
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520385266b.5.1798626388081;
        Wed, 30 Dec 2026 02:26:28 -0800 (PST)
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520382466b.5.1798626387681;
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm992021966b.10.2026.12.30.02.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Message-ID: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
Date: Wed, 30 Dec 2026 11:26:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azLf3PPkPsRtY9p5@inochi.infowork>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: g4HrZSb0dLDskD3jYEbvieIkxDT3G-x3NND6F8mdVy4_1798626388
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_022632_863859_AA9AA8FA 
X-CRM114-Status: UNSURE (   7.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjgvMTIvMjYgMjM6MTcsIElub2NoaSBBbWFvdG8gd3JvdGU6Cj4+ICtzdGF0aWMgY29uc3Qg
c3RydWN0IHBoeV9vcHMgazNfdXNiM19wb3J0YV9waHlfb3BzID0gewo+PiArCS5pbml0CQk9IGsz
X3VzYjNfcGh5X2luaXQsCj4+ICsJLmV4aXQJCT0gazNfdXNiM19waHlfZXhpdCwKPj4gKwkucG93
ZXJfb24JPSBrM191c2IzX3BoeV9wb3dlcl9vbiwKPj4gKwkucG93ZXJfb2ZmCT0gazNfdXNiM19w
aHlfcG93ZXJfb2ZmLAo+PiArCS5vd25lcgkJPSBUSElTX01PRFVMRSwKPj4gK307Cj4+ICsKPiAK
PiBTaGFsbCB3ZSB1c2UgazNfcGNpZV9waHlfb3BzIGluIHBoeS1rMy1jb21tb24uYz8KPiAKPiBJ
SVJDIHRoZSB0eXBlIEMgcGh5IGFuZCB0aGUgbm9ybWFsIHBoeSBzaGFyZSB0aGUgc2FtZSBiYWNr
ZW5kCgpIaSBJbm9jaGksCgpUaGUgYmFja2VuZCByZWdpc3RlciBpbml0IHNlcXVlbmNlIGlzIGlu
ZGVlZCBzaGFyZWTigJR0aGlzIGRyaXZlciBjYWxscwprM191c2IzcGh5X2luaXRfcG9ydCgpIG9u
IGJvdGggcmVnaXN0ZXIgY29waWVzLgoKVGhlIHBoeV9vcHMgdGhlbXNlbHZlcyBjYW5ub3QgYmUg
cmV1c2VkIGRpcmVjdGx5LCB0aG91Z2guIFRoZSBjb21tb24gb3BzCm9wZXJhdGUgb24gYSBsYW5l
IGdyb3VwIChvbmUgbWFwcGVkIGJhc2Ugd2l0aCBsYW5lIG9mZnNldHMgaW5zaWRlIHRoZSBzYW1l
CnJlZ2lvbiksIHdoZXJlYXMgUG9ydCBBIGhhcyB0d28gaW5kZXBlbmRlbnQgcmVnaXN0ZXIgcmVn
aW9ucyAodHdvIHJlZwplbnRyaWVzIDB4MTAwMDAgYXBhcnQsIDB4MjAwIGxvbmcgZWFjaCkuIEFk
ZGl0aW9uYWxseSwgdGhlIGNvbW1vbiBvcHMgb25seQppbXBsZW1lbnQgLmluaXQsIHdoaWxlIFBv
cnQgQSBhbHNvIG5lZWRzIC5leGl0IGFuZCAucG93ZXJfb24vLnBvd2VyX29mZgp0byBtYW5hZ2Ug
dGhlIHBvd2VyLWRvd24gb3ZlcnJpZGUgYW5kIHRoZSBMRlBTIFJYIGZpbHRlciB2aWEgcmVnaXN0
ZXJzCnRoZSBjb21ibyBkcml2ZXIgbmV2ZXIgdG91Y2hlcy4KCkJlY2F1c2Ugb2YgdGhhdCwgdGhl
IGRyaXZlciBrZWVwcyBpdHMgb3duIG9wcyB3cmFwcGluZyB0aGUgc2hhcmVkIGluaXQKc2VxdWVu
Y2UuCgotLSAKQmVzdCByZWdhcmRzLApJa2VyIFBlZHJvc2EKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
