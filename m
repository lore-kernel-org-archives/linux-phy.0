Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D8B606A687
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tIKWp16k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jWvA9nB1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Voew1Tdr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AohS3p6HizxoAuU0iqGK+4Rwkjom/Z+UKzUAAjgoA8E=; b=tIKWp16kUPKkO7we4QXeV3rLQ4
	Z+Z5qRWnpVyXvAzA6j7PsFbB4mfcj7NVQ5Y2LAEX06mZ0axqGgQY+JpoXZGKnD1um/joZpOyw12Y8
	SR1lp6lg1SkdoDY4RkIWTFzAxFCJAa3kEHEmKgQVQnW4566L1SSWnlYyuygUL1XqJLkn8PQ3KImEF
	48vRvkhCO959oKjfOy61XhnNuhvTkkPvPhhW/Sk7qEVDiuoEdVfJVemVnAbJir29EccJFFG2Kxpp5
	nxe7uP8GFBokJ5AuGKUWCHXTTweqV9teJuaEQS2H2HYd85tMaLEFJVopfVh5VocIljFesuhQKsNTV
	YUy/qIyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrK-0000000Bpid-0KlG;
	Wed, 09 Dec 2026 11:29:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrG-0000000Bpea-3auq
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=; b=jWvA9nB17x5knZ8px/ATAHgqgK
	ha8DZDosWF20qe5J9sKzvuPKb3KaaPcvl1+Kry/LN/pa8vPQgzQyzXhzjj579nyz4oskMDl4guHf0
	dRRJ8LExQ67uRIKSLP1qqxv0XgNFYPOJ3/JALLPRfeugJQFFrsAuIN9wTGqSTq3roJubGlZ/HPCji
	QBI8Y2RL2G4eLoMNVl46SpM0wID1TQDfWN8K1bfb0WUyAIYoikyNn3ZhAL7AvYenC19f8uhy4/AP6
	UTb7oHhxjgV/wlWqXEQMYJ7EJeIAXvOSqUYIFADefBuusDHjlvT/9X//jXm0i1R++A1lyKQbshMY6
	+um3RvEQ==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrC-00000000dc8-1XsM
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:13 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5545be0390so104255766b.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815746; x=1797420546; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=Voew1TdrWPq3koHa3LXrWxYcg5kTdASTr8WIKYw9zw9UXKv+r2RDgGOLjvXkQjir7x
         kii30PKo0xYy2ktEuMgFTB0eR2piNfEtXIf3amrHcMZIR6bH95MA6G2NuPKxNU6YmDIe
         wi1WxlbZaQFwnWKr/VTVnCp/fZXx6/1GtjYZfRp3LAArtjBheTw6bmO9YA0jG99acKS+
         QoWadlP0uqWVfX0M4IzFkX8lkqALHp2QWrLJd37hbup4N4PGmNkEoWuuof38b0LMBknj
         AvicUcg4G9NaJJekQVCHiWCIVyDPKmdP7WFpLNITmjkaKOBiV/JidUN/HMHHifq4Cn2G
         tLOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815746; x=1797420546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=Z4qtNj4+1iL1RnAVoHWJJHu4flRsv399uV1Fyl19VVmVQNRgV1/zFXIQC7tGkvusM7
         QrX9P1RN1Kjwo6IXxasiuW0WQG6UkkdtJpcM5pq5xELeT0xpGJga1mbIkB4rC2Gr05og
         ON9Cw4ethYanVNXLzODTbpJxajkJthSRKhXD5Hxv+A7ArBB0KgciENHY9iXuI0psHBZR
         bYNwGCFuPOphv9fS2xb9XywjF2jSZ3v2Vho/xjkwMMfGQpr24irYyMzAOmHImKpXW60W
         lEYgeCZ7HjO2f5zx6jTBL6HCxktnocc234MspHGvqui7nH3EaL7rMn7mhtnFlJV89Pz5
         Cq2A==
X-Forwarded-Encrypted: i=1; AL+hErFp8ovt4rPZJmMr4oVbfUMLYaPgokxRvihYYbbM6DUA6olnDT2uQaO3nxwR0RvYnP9hna8WU0iFyJs=@lists.infradead.org
X-Gm-Message-State: AB4q+uG2f0uljRyAyZyUAyGLAiwRs9qJRh/BlmArb5DqAWtV8sCGotYE
	iCOfOOOxZ7F/BCBCe4ZvXGORwjtKT1ehkbnHdngmxXvOxTGTIzIOPilfN3TNNTLmQx1YORfjWDX
	DHipyq9o=
X-Gm-Gg: AZFdTZdGyyLDovrA8zQ8a7xLQ8E0nCEIoV+g0DYRqE0n4NneAriWnv2Qit1hGKk1ppS
	xwkU+5fgWwYtLGCwtktz4ENxYuSUtH35U4k51TkePB6jxVGEuqQh5lqG5hlIB9DBs1xnetpS2pK
	Ut6JVHvzxbh7mT3iwj98cuCueWHVam7STQURXiYQsOAdW3PkRgi5JQgxZMwp1HOLbB2AdhA0+9o
	dUNGzgu+w0jMna3JMWIR4JoQMFJHSlmABGLQOwi1KE7P6A99TIm/zFDpJJ3N19iordMXA9FGhXM
	WEBpQKk4oW3P8C4+G9RupF7X1wA0xfk12LAxuksOJNCy+dBO1UMIycxUq1xSsliDtSYLb+tqqZe
	ZMUuw0TX/NRlbn3o4658rXir5+S7mJMdZtRAshB9h4VL5Fx1MfFhJMZjQQh7/aa9Nm36i+oVhK4
	YCUH1LEOc1f8T6Oh3bjcj5JRXmj2PLzlJlqlTDpupR2KFiRbBOFhbWFvb8NvupxaaqQLYk0Pg7G
	UXndbdlo1Qcl+cO2Edgp/L38ebrmgQqOHRZtsdFjOsl6QjuVGHaCE7t9ENGo9eOLf+o7DXG0sJf
	TkfzRVSxG2odln16kbuGusghvFlV9tCuRCliS6afHCLQkJ+A9yqd+LcXw8Z0I2ATHeEbawT8uX0
	pz61qC/lTzeiyMGD0aXE=
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr189095666b.0.1796815745952;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:04 +0000
Subject: [PATCH v3 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-gs101-usb-phy-orientation-v3-2-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112910_516849_1EF7F496 
X-CRM114-Status: UNSURE (   8.97  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UGh5IHR1bmluZ3MgdG8gYmUgYXBwbGllZCBhZnRlciBsb2NrIGFyZSBuZXZlciBhcHBsaWVkIG9u
IGdzMTAxLgoKT24gZ3MxMDEsIGdzMTAxX3R1bmVzX3BpcGUzX3Bvc3Rsb2NrW10gZGlzYWJsZXMg
dGhlIGhpZ2gtc3BlZWQgc3F1ZWxjaApkZXRlY3RvciB3aGVuIGluIFAzIC8gVTMgdG8gc2F2ZSBz
b21lIHBvd2VyLiBJbiBVMyAoVVNCMyBzdXNwZW5kKSB0aGVyZQppcyBubyBTdXBlclNwZWVkIGRh
dGEgdHJhZmZpYyB0byBkZXRlY3QsIGFuZCBsaW5rIHdha2V1cCB1c2VzIExGUFMKdGhyb3VnaCBh
IHNlcGFyYXRlIGxvdy1mcmVxdWVuY3kgZGV0ZWN0b3IuIERpc2FibGluZyB0aGUgaGlnaC1zcGVl
ZCBSWApzcXVlbGNoIGRldGVjdG9yIGluIFUzIGF2b2lkcyBrZWVwaW5nIGl0IHBvd2VyZWQgd2hp
bGUgdGhlIGxpbmsgaXMKc3VzcGVuZGVkLgoKQXBwbHkgUFRTX1BJUEUzX1BPU1RMT0NLIG9uY2Ug
dGhlIFBMTCBhbmQgdGhlIENEUiBoYXZlIGxvY2tlZC4KCkZpeGVzOiAzMjI2N2MyOWJjN2QgKCJw
aHk6IGV4eW5vczUtdXNiZHJkOiBzdXBwb3J0IEV4eW5vcyBVU0JEUkQgMy4xIGNvbWJvIHBoeSAo
SFMgJiBTUykiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpSZXZpZXdlZC1ieTogUGV0ZXIg
R3JpZmZpbiA8cGV0ZXIuZ3JpZmZpbkBsaW5hcm8ub3JnPgpSZXZpZXdlZC1ieTogTWFuaXZhbm5h
biBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KU2ln
bmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KLS0t
CiBkcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jIHwgMiArKwogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3NhbXN1
bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1
LXVzYmRyZC5jCmluZGV4IGNjYWYwZjI3YzRjOC4uZjY0NzY4OGMzYmZiIDEwMDY0NAotLS0gYS9k
cml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCisrKyBiL2RyaXZlcnMvcGh5
L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKQEAgLTE3NDUsNiArMTc0NSw4IEBAIHN0YXRp
YyBpbnQgZXh5bm9zNV91c2JkcmRfZ3MxMDFfcGlwZTNfaW5pdChzdHJ1Y3QgZXh5bm9zNV91c2Jk
cmRfcGh5ICpwaHlfZHJkKQogCWlmIChyZXQpCiAJCXJldHVybiByZXQ7CiAKKwlleHlub3M1X3Vz
YmRyZF9hcHBseV9waHlfdHVuZXMocGh5X2RyZCwgUFRTX1BJUEUzX1BPU1RMT0NLKTsKKwogCS8q
CiAJICogU2V0IHRoaXMgd2hpbGUgc3RpbGwgaG9sZGluZyBwaHlfbXV0ZXgsIHNvIHRoYXQgdGhl
IG9yaWVudGF0aW9uCiAJICogc3dpdGNoIGNhbGxiYWNrIGNhbid0IG1pc3MgYW4gb3JpZW50YXRp
b24gY2hhbmdlLgoKLS0gCjIuNTYuMS45ODcuZzJlYzBhYjQyNjAtZ29vZwoKCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
