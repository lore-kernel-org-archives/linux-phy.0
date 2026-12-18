Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D30606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4xVqxkP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P322Jbkr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LAuu6Yis4jVlgPZlRdA6Aouu8Vo55Hc47kKFA40uHak=; b=M4xVqxkPNLyZYBu2N6zuBP5sHS
	S6gylQTKKvuYKFioCsgEFfLFgaHgJkO5JHbLVz9YlBF2AfR+UVtCApeUdErLv8GluwMhxZq9alUpu
	BzBYpbzzoLeri4Sjhl0V+mg0acCeSsaPHH3QKru/mnhyfFjXcVJsrrmAenF71k+CuwoOH0qZQa0O1
	dfmWmbMrIeHL2IVbr22iJaZjGJ1wg1FwNY6lzpBFNbRB8ij+GRuYqvnLhuEfjXHwWotsGZKTt+GOO
	DvexN+2XOcW5w9TQ9OoquY8Owl3I3JKeF+yyXpjcKGvHjKytrCb4rUrjGHTvB10Hh4J/g9rD4VI4/
	66LgigtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3q-000000020cc-16rH;
	Fri, 18 Dec 2026 10:19:38 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3m-000000020a6-41fw
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:37 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c560b2eaa55so253963766b.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=P322Jbkrog81pIVxkmw75UloW+FIo57M8My0VWLo1NvA5CyaBFvTbTUVTEvN2IhhWK
         SDFNmHshErcbikzxEdTIe9otEUPRdCUKs7dGU/NZClmxu/lEsPFlBWk/Jai0d7nCeUIe
         UijmhLQrJcYFU85ZNtW319jyH/txFDvaaS7cW4Q+bVlyPOwjZK1ve+BnRhrF1ZJlcPRQ
         dUExFjTzbNmtBDXPmAFIwm+oKM3e9ffSU/VKhvrvITbJecWQZ/QOlMIOLwJHBka66aom
         aruAVOvgI01RzerCNXeR95aKUjxfM1bhvYZ3McdPYeHoflhgplSMNnfoz0e1OVR4BFI9
         Wlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=RxHexnMFWdhCcUXFSzs0po1XGhATjE7+YnORYOIYlR6ZTs5Y34FA+fNb+/GbdwRqwB
         U7bhLLfKiIJTPqrtRPjd60wX1V8Tt+G2OiUVVwuQOFkEp/AoXbu6LiDRLcvQki2B7HW2
         IkUOnogkiWV/YFaS+t9kWuHf8isz7uEES7b3+Iii0/DY4NR+rwFKfdLMnUgryF9sYmdO
         CtcySVxH9GCN7KHsGgjVUvIv92vvzyWs/UXYTVGIl5d6RdWh0BoVwaGwMZ6t93tcnjf5
         w4zqwIMD6HoEsAuWwsWH8jOX41d1d3U75QYicRnnZdp3j+3tr4x+oEXOXh3XuW+8EfCk
         P6LQ==
X-Forwarded-Encrypted: i=1; AL+hErGYsGYGMNuDg1317SGjxPFXJA7xOXBkDKGSIkBxKXtegmxz8lziuZ8J0HX1JW5R/7raI5asrNApoBM=@lists.infradead.org
X-Gm-Message-State: AB4q+uElD1+rpvirF0TLGuVBZVmPdKkdCNfawOhUfXHgt7fwvisjMndY
	8+G6ghN7XGNo0diSLLZ8PEhlg2izjZZ8+gDKv081jchHYcFenAxz3uw8owhqaTcYa3k=
X-Gm-Gg: AZFdTZeh/lu5zL0p79SCGUabWdCZgRPcCxiYvkA5NOfo2CktZ+dbLUOsIw5l9prxFG4
	iw3QPJs3CODBVd131cklNLrsJxxzIhK4Oj/WE9k6KJkJiekaLhQJBdS19rEdOOAq0QeU31kRjQF
	gTmXax8Pbua/KpunQOdG1NZcsDtAUmOZq/pNFKX+JZ7h14R1rL2Uf2cWLHHoW6xlHeuGY7AXjhM
	+9miIT5YAyoNrKcFa0TBFX3i1QN6+UIoCJmdQikAXySLztf3ldyqyyonY0RqGmGf4NUcAM0mH2E
	nfxiHEM2AmNQUTi+ira3BshVf214l/ujBZUaTc1jT7Up5VGWIGc4JGUD3Rlxe+vCRe6F5xWnX+r
	SxPuzo9Wz+MLZ0rG1WFdNXELD4mo0Vg+nDHYCsH2o/xj9k5kS76gFTIjcPPfZYAoJ7+vQfwjvhA
	nJIOfmtTLFeqD9NKtLlba00U3IXLb2ApEDmxeNnY6i+vohw6edL51uW5a9O76sTIpSzvAINLGjf
	6v3S8Y2hDIMLn1JywUslUkeqmYVKCuLdT+rXDiQrV5ya1QRiG+2Jvxaa+1oY5rxPu1JnTbOVk9k
	xYMbIXCbuuOsbC/2FkrY4JJsE2YTEkn6RCnALGePfMDMDG2KJwNMsIwON1TPBMPAPgQ/qVVn+3I
	D+0zqSvU6HzanXNuv90ybjE8MASfdLFeufQxIa9Pt
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr336453766b.38.1797589172973;
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Fri, 18 Dec 2026 10:19:30 +0000
Message-Id: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIALIIJWsC/43OTQrCMBAF4KuUrB3JTGJ/XHkPcZHEpA1IU5JaL
 KV3N7pREcTNwBt438zCko3eJrYvFhbt5JMPfQ5yUzDTqb614M85M+JUImIDbUKOcE0ahm6GkMv
 9qMbcAimNqR1Kx4mz3B+idf72tI+nnDufxhDn56kJH9t/1AkBQTthpM6Tanu4+F7FsA2xZQ92o
 jeKxC+KgIMQJTq1c9VOii9KvCjiP78SmaqVpgpJKymbD2pd1zs7Zf39WQEAAA==
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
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
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021935_014755_8F10C52D 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBjb250YWlucyB0d28gZml4ZXMgZm9yIHRoZSBVU0IgMy4xIFBJUEUz
IFBIWSBpbml0aWFsaXphdGlvbgpvbiBHb29nbGUgVGVuc29yIGdzMTAxOgoKMS4gUmUtaW5pdGlh
bGl6ZSB0aGUgUElQRTMgUEhZIGZyb20gdGhlIFR5cGUtQyBvcmllbnRhdGlvbiBzd2l0Y2gKICAg
Y2FsbGJhY2sgd2hlbiB0aGUgb3JpZW50YXRpb24gY2hhbmdlcyB3aGlsZSB0aGUgUEhZIGlzIGFs
cmVhZHkKICAgaW5pdGlhbGl6ZWQuIFdoZW4gYSBjYWJsZSBpcyBjb25uZWN0ZWQgZHVyaW5nIGJv
b3QsIHRoZSBQSFkgY2FuIGJlCiAgIGluaXRpYWxpemVkIGJlZm9yZSB0aGUgVENQQyByZXBvcnRz
IHRoZSBvcmllbnRhdGlvbiwgYW5kIERXQzMgcnVudGltZQogICBQTSBpcyBmb3JiaWRkZW4gYnkg
ZGVmYXVsdC4gV2l0aG91dCByZS1pbml0aWFsaXppbmcsIHRoZSBTdXBlclNwZWVkCiAgIGxhbmVz
IHN0YXkgcHJvZ3JhbW1lZCBmb3IgdGhlIHdyb25nIG9yaWVudGF0aW9uIGFuZCB0aGUgbGluayBj
b21lcyB1cAogICBpbiBoaWdoLXNwZWVkIG9ubHkuCgoyLiBBcHBseSB0aGUgZXhpc3RpbmcgZ3Mx
MDFfdHVuZXNfcGlwZTNfcG9zdGxvY2tbXSB0YWJsZSBvbmNlIHRoZSBQTEwKICAgYW5kIENEUiBo
YXZlIGxvY2tlZC4gSXQgZGlzYWJsZXMgdGhlIGhpZ2gtc3BlZWQgUlggc3F1ZWxjaCBkZXRlY3Rv
cgogICBpbiBQMyAvIFUzIHRvIHNhdmUgcG93ZXIgd2hpbGUgdGhlIGxpbmsgaXMgc3VzcGVuZGVk
LiBUaGUgdGFibGUgd2FzCiAgIGFkZGVkIGluIGNvbW1pdCAzMjI2N2MyOWJjN2QgKCJwaHk6IGV4
eW5vczUtdXNiZHJkOiBzdXBwb3J0IEV4eW5vcwogICBVU0JEUkQgMy4xIGNvbWJvIHBoeSAoSFMg
JiBTUykiKSBidXQgbmV2ZXIgYXBwbGllZC4KClNpZ25lZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlr
IDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQpDaGFuZ2VzIGluIHY0OgotIFBhdGNoIDE6
IFJldHJ5IFBJUEUzIHJlLWluaXQgb24gcmVwbHVnIGluIHRoZSBzYW1lIG9yaWVudGF0aW9uIGFm
dGVyCiAgYSBmYWlsZWQgcmUtaW5pdCAoU2FzaGlrbykKLSBkcm9wIFJldmlld2VkLWJ5IHRhZ3Mg
b24gcGF0Y2ggMSBkdWUgdG8gdGhpcwotIFBhdGNoIDIgaXMgdW5jaGFuZ2VkIGZyb20gdjMKLSBM
aW5rIHRvIHYzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjA5LWdzMTAxLXVzYi1w
aHktb3JpZW50YXRpb24tdjMtMC04YWIyNzEyYmE0NDlAbGluYXJvLm9yZwoKQ2hhbmdlcyBpbiB2
MzoKLSByZWJhc2Ugb250byBuZXh0LTIwMjYxMjA4Ci0gY29sbGVjdCB0YWdzCi0gTGluayB0byB2
MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTEyMy1nczEwMS11c2ItcGh5LW9yaWVu
dGF0aW9uLXYyLTAtMzM2MWZhNWY3NTQzQGxpbmFyby5vcmcKCkNoYW5nZXMgaW4gdjI6Ci0gQWRk
IHBhdGNoIDIgdG8gYXBwbHkgdGhlIGV4aXN0aW5nIGdzMTAxIHBvc3Rsb2NrIHR1bmluZyB0YWJs
ZQogIChQVFNfUElQRTNfUE9TVExPQ0spLgotIFBhdGNoIDEgaXMgdW5jaGFuZ2VkIGZyb20gdjEu
Ci0gTGluayB0byB2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTExOS1nczEwMS11
c2ItcGh5LW9yaWVudGF0aW9uLXYxLTEtYmYzYzRiYmYzMjhlQGxpbmFyby5vcmcKCi0tLQpBbmRy
w6kgRHJhc3ppayAoMik6CiAgICAgIHBoeTogZXh5bm9zNS11c2JkcmQ6IGdzMTAxOiByZS1pbml0
IFBJUEUzIG9uIG9yaWVudGF0aW9uIGNoYW5nZQogICAgICBwaHk6IGV4eW5vczUtdXNiZHJkOiBh
cHBseSBnczEwMSBwb3N0bG9jayB0dW5pbmcKCiBkcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlu
b3M1LXVzYmRyZC5jIHwgNzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIDEgZmls
ZSBjaGFuZ2VkLCA2NyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQotLS0KYmFzZS1jb21t
aXQ6IDk1MDY5NTliZDhiMzE5MjZlMjlkZTk0ZWI0ZWRhZGY0ZmYyYjE2NTMKY2hhbmdlLWlkOiAy
MDI2MTExOS1nczEwMS11c2ItcGh5LW9yaWVudGF0aW9uLTQ0Y2M4ZjE0ZjAyMAoKQmVzdCByZWdh
cmRzLAotLSAgCkFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+CgoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
